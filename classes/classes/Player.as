package classes
{
   import classes.BodyParts.Arms;
   import classes.BodyParts.Ears;
   import classes.BodyParts.Eyes;
   import classes.BodyParts.Face;
   import classes.BodyParts.Horns;
   import classes.BodyParts.LowerBody;
   import classes.BodyParts.RearBody;
   import classes.BodyParts.Skin;
   import classes.BodyParts.Tail;
   import classes.BodyParts.Tongue;
   import classes.BodyParts.Wings;
   import classes.GlobalFlags.kACHIEVEMENTS;
   import classes.GlobalFlags.kFLAGS;
   import classes.IMutations.IMutationsLib;
   import classes.Items.Armor;
   import classes.Items.ArmorLib;
   import classes.Items.Equipable;
   import classes.Items.FlyingSwords;
   import classes.Items.HeadJewelry;
   import classes.Items.HeadJewelryLib;
   import classes.Items.IDynamicItem;
   import classes.Items.IELib;
   import classes.Items.ItemConstants;
   import classes.Items.ItemEffect;
   import classes.Items.ItemEffectType;
   import classes.Items.Jewelry;
   import classes.Items.JewelryLib;
   import classes.Items.MiscJewelry;
   import classes.Items.Necklace;
   import classes.Items.NecklaceLib;
   import classes.Items.Shield;
   import classes.Items.Undergarment;
   import classes.Items.Vehicles;
   import classes.Items.Weapon;
   import classes.Items.WeaponRange;
   import classes.Races.HumanRace;
   import classes.Scenes.Combat.Combat;
   import classes.Scenes.Combat.CombatAbilities;
   import classes.Scenes.Combat.CombatAbility;
   import classes.Scenes.Monsters.Goblin;
   import classes.Scenes.Monsters.GoblinAssassin;
   import classes.Scenes.Monsters.GoblinShaman;
   import classes.Scenes.Monsters.GoblinWarrior;
   import classes.Scenes.Monsters.Hollow;
   import classes.Scenes.NPCs.AetherTwinsFollowers;
   import classes.Scenes.NPCs.BelisaFollower;
   import classes.Scenes.NPCs.EvangelineFollower;
   import classes.Scenes.NPCs.Forgefather;
   import classes.Scenes.NPCs.JojoScene;
   import classes.Scenes.NPCs.LunaFollower;
   import classes.Scenes.NPCs.SophieFollowerScene;
   import classes.Scenes.NPCs.TyrantiaFollower;
   import classes.Scenes.Places.HeXinDao.AdventurerGuild;
   import classes.Scenes.Places.Mindbreaker;
   import classes.Scenes.Places.TelAdre.UmasShop;
   import classes.Scenes.Places.WoodElves;
   import classes.Scenes.Pregnancy;
   import classes.Scenes.SceneLib;
   import classes.Stats.Buff;
   import classes.Stats.Skills.AlchemySkill;
   import classes.Stats.StatUtils;
   import classes.StatusEffects.HeatEffect;
   import classes.StatusEffects.RutEffect;
   import classes.internals.EnumValue;
   import classes.internals.Utils;
   import classes.lists.BreastCup;
   
   use namespace namespace1;
   
   public class Player extends Character
   {
      
      public static const MAX_NUM_ITEM_SLOTS:int = 50;
      
      public var startingRace:String = "human";
      
      public var slotName:String = "VOID";
      
      public var autoSave:Boolean = false;
      
      public var lustVuln:Number = 1;
      
      public var combatMastery:Array = [{
         "combat":"Feral",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Feral Beast</b>"
      },{
         "combat":"Gauntlet",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Gauntlets</b>"
      },{
         "combat":"Dagger",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Dagger</b>"
      },{
         "combat":"Sword",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Sword</b>"
      },{
         "combat":"Axe",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Axe</b>"
      },{
         "combat":"Bludgeon",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Bludgeon</b>"
      },{
         "combat":"Dueling",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Dueling</b>"
      },{
         "combat":"Polearm",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Polearm</b>"
      },{
         "combat":"Spear",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Spear</b>"
      },{
         "combat":"Whip",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Whip</b>"
      },{
         "combat":"Exotic",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Exotic</b>"
      },{
         "combat":"Archery",
         "level":0,
         "experience":0,
         "melee":false,
         "subtype":2,
         "desc":"\n<b>Dao of Archery</b>"
      },{
         "combat":"Throwing",
         "level":0,
         "experience":0,
         "melee":false,
         "subtype":2,
         "desc":"<b>Dao of Throwing Weapons</b>"
      },{
         "combat":"Firearms",
         "level":0,
         "experience":0,
         "melee":false,
         "subtype":2,
         "desc":"<b>Dao of Firearms</b>"
      },{
         "combat":"DualSmall",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"\n<b>Dual Wield Mastery - Small</b>"
      },{
         "combat":"DualNormal",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dual Wield Mastery - Normal</b>"
      },{
         "combat":"DualLarge",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dual Wield Mastery - Large</b>"
      },{
         "combat":"DualFirearm",
         "level":0,
         "experience":0,
         "melee":false,
         "subtype":2,
         "desc":"<b>Dual Wield Mastery - Firearms</b>"
      },{
         "combat":"Small",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"\n<b>Weapon Mastery - Small</b>"
      },{
         "combat":"Normal",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Weapon Mastery - Normal</b>"
      },{
         "combat":"Large",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Weapon Mastery - Large</b>"
      },{
         "combat":"Massive",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Weapon Mastery - Massive</b>"
      },{
         "combat":"Spell",
         "level":0,
         "experience":0,
         "melee":false,
         "subtype":3,
         "desc":"<b>Spell Mastery</b>"
      },{
         "combat":"Unarmed",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dao of Fists</b>"
      },{
         "combat":"DualMassive",
         "level":0,
         "experience":0,
         "melee":true,
         "subtype":1,
         "desc":"<b>Dual Wield Mastery - Massive</b>"
      }];
      
      public var cooldowns:Array = [];
      
      public var durations:Array = [];
      
      public var miningLevel:Number = 0;
      
      public var miningXP:Number = 0;
      
      public var farmingLevel:Number = 0;
      
      public var farmingXP:Number = 0;
      
      public var herbalismLevel:Number = 0;
      
      public var herbalismXP:Number = 0;
      
      public var teaseLevel:Number = 0;
      
      public var teaseXP:Number = 0;
      
      public var alchemySkillStat:AlchemySkill;
      
      public var hunger:Number = 0;
      
      public var trueMutations:Array = [];
      
      public var perkPoints:Number = 0;
      
      public var statPoints:Number = 0;
      
      public var superPerkPoints:Number = 0;
      
      public var ascensionPerkPoints:Number = 0;
      
      public var tempStr:Number = 0;
      
      public var tempTou:Number = 0;
      
      public var tempSpe:Number = 0;
      
      public var tempInt:Number = 0;
      
      public var tempWis:Number = 0;
      
      public var tempLib:Number = 0;
      
      private var pregnancy:Pregnancy = new Pregnancy();
      
      public var itemSlots:Array;
      
      public var previouslyWornClothes:Array = [];
      
      private var _equipment:Array = [];
      
      private var _modArmorName:String = "";
      
      public var potions:Array = [];
      
      public var racialScores:Array = [];
      
      private var bodyDataChaced:BodyData;
      
      public function Player()
      {
         var _loc3_:EnumValue = null;
         super();
         var _loc1_:int = 0;
         while(_loc1_ < CombatAbility.Registry.length)
         {
            this.cooldowns[_loc1_] = 0;
            _loc1_++;
         }
         var _loc2_:int = 0;
         while(_loc2_ < CombatAbility.Registry.length)
         {
            this.durations[_loc2_] = 0;
            _loc2_++;
         }
         this.itemSlots = [];
         _loc1_ = 0;
         while(_loc1_ < MAX_NUM_ITEM_SLOTS)
         {
            this.itemSlots.push(new ItemSlotClass());
            _loc1_++;
         }
         for each(_loc3_ in ItemConstants.EquipmentSlots)
         {
            this._equipment[_loc3_.value] = _loc3_.nothing();
         }
         this.alchemySkillStat = new AlchemySkill(this);
         statStore.addStat(this.alchemySkillStat);
      }
      
      public static function requiredXPAt(param1:int) : int
      {
         var _loc2_:Number = 100;
         if(param1 >= 42)
         {
            _loc2_ += 100;
         }
         if(param1 >= 102)
         {
            _loc2_ += 100;
         }
         if(param1 >= 180)
         {
            _loc2_ += 100;
         }
         return int((param1 + 1) * _loc2_);
      }
      
      final protected function outputText(param1:String, param2:Boolean = false) : void
      {
         if(param2)
         {
            EngineCore.clearOutputTextOnly();
         }
         EngineCore.outputText(param1);
      }
      
      protected function get pc() : PlayerController
      {
         return game.playerController;
      }
      
      public function initCombatMastery() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this.combatMastery)
         {
            this.combatMastery[_loc1_].level = 0;
            this.combatMastery[_loc1_].experience = 0;
         }
      }
      
      public function loadCombatMastery(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            this.combatMastery[param1[_loc2_].index].level = param1[_loc2_].level;
            this.combatMastery[param1[_loc2_].index].experience = param1[_loc2_].experience;
            _loc2_++;
         }
      }
      
      public function get alchemySkillLevel() : Number
      {
         return this.alchemySkillStat.level;
      }
      
      override public function pregnancyUpdate() : Boolean
      {
         return this.pregnancy.updatePregnancy();
      }
      
      override public function set armorValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.armorValue.");
      }
      
      override public function set armorName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.armorName.");
      }
      
      override public function set armorDef(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.armorDef.");
      }
      
      override public function set armorMDef(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.armorMDef.");
      }
      
      override public function set armorPerk(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.armorPerk.");
      }
      
      override public function set weaponName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponName.");
      }
      
      override public function set weaponVerb(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponVerb.");
      }
      
      override public function set weaponAttack(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponAttack.");
      }
      
      override public function set weaponValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponValue.");
      }
      
      override public function set weaponOffhandName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponOffhandName.");
      }
      
      override public function set weaponOffhandVerb(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponOffhandVerb.");
      }
      
      override public function set weaponOffhandAttack(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponOffhandAttack.");
      }
      
      override public function set weaponOffhandValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponOffhandValue.");
      }
      
      override public function set weaponRangeName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponRangeName.");
      }
      
      override public function set weaponRangeVerb(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponRangeVerb.");
      }
      
      override public function set weaponRangeAttack(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponRangeAttack.");
      }
      
      override public function set weaponRangePerk(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponRangePerk.");
      }
      
      override public function set weaponRangeValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.weaponRangeValue.");
      }
      
      override public function set miscjewelryName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.miscjewelryName.");
      }
      
      override public function set miscjewelryEffectId(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.miscjewelryEffectId.");
      }
      
      override public function set miscjewelryEffectMagnitude(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.miscjewelryEffectMagnitude.");
      }
      
      override public function set miscjewelryPerk(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.miscjewelryPerk.");
      }
      
      override public function set miscjewelryValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.miscjewelryValue.");
      }
      
      override public function set miscjewelryName2(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.miscjewelryName2.");
      }
      
      override public function set miscjewelryEffectId2(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.miscjewelryEffectId2.");
      }
      
      override public function set miscjewelryEffectMagnitude2(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.miscjewelryEffectMagnitude2.");
      }
      
      override public function set miscjewelryPerk2(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.miscjewelryPerk2.");
      }
      
      override public function set miscjewelryValue2(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.miscjewelryValue2.");
      }
      
      override public function set headjewelryName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.headjewelryName.");
      }
      
      override public function set headjewelryEffectId(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.headjewelryEffectId.");
      }
      
      override public function set headjewelryEffectMagnitude(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.headjewelryEffectMagnitude.");
      }
      
      override public function set headjewelryPerk(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.headjewelryPerk.");
      }
      
      override public function set headjewelryValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.headjewelryValue.");
      }
      
      override public function set necklaceName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.necklaceName.");
      }
      
      override public function set necklaceEffectId(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.necklaceEffectId.");
      }
      
      override public function set necklaceEffectMagnitude(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.necklaceEffectMagnitude.");
      }
      
      override public function set necklacePerk(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.necklacePerk.");
      }
      
      override public function set necklaceValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.necklaceValue.");
      }
      
      override public function set jewelryName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.jewelryName.");
      }
      
      override public function set jewelryEffectId(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.jewelryEffectId.");
      }
      
      override public function set jewelryEffectMagnitude(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.jewelryEffectMagnitude.");
      }
      
      override public function set jewelryPerk(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.jewelryPerk.");
      }
      
      override public function set jewelryValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.jewelryValue.");
      }
      
      override public function set jewelryName2(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.jewelryName2.");
      }
      
      override public function set jewelryEffectId2(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.jewelryEffectId2.");
      }
      
      override public function set jewelryEffectMagnitude2(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.jewelryEffectMagnitude2.");
      }
      
      override public function set jewelryPerk2(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.jewelryPerk2.");
      }
      
      override public function set jewelryValue2(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.jewelryValue2.");
      }
      
      override public function set shieldName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.shieldName.");
      }
      
      override public function set shieldBlock(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.shieldBlock.");
      }
      
      override public function set shieldPerk(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.shieldPerk.");
      }
      
      override public function set shieldValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.shieldValue.");
      }
      
      override public function set upperGarmentName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.upperGarmentName.");
      }
      
      override public function set upperGarmentPerk(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.upperGarmentPerk.");
      }
      
      override public function set upperGarmentValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.upperGarmentValue.");
      }
      
      override public function set lowerGarmentName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.lowerGarmentName.");
      }
      
      override public function set lowerGarmentPerk(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.lowerGarmentPerk.");
      }
      
      override public function set lowerGarmentValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.lowerGarmentValue.");
      }
      
      override public function set vehiclesName(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.vehiclesName.");
      }
      
      override public function set vehiclesEffectId(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.vehiclesEffectId.");
      }
      
      override public function set vehiclesEffectMagnitude(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.vehiclesEffectMagnitude.");
      }
      
      override public function set vehiclesPerk(param1:String) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.vehiclesPerk.");
      }
      
      override public function set vehiclesValue(param1:Number) : void
      {
         CoC_Settings.error("ERROR: attempt to directly set player.vehiclesValue.");
      }
      
      public function get modArmorName() : String
      {
         if(this._modArmorName == null)
         {
            this._modArmorName = "";
         }
         return this._modArmorName;
      }
      
      public function set modArmorName(param1:String) : void
      {
         if(param1 == null)
         {
            param1 = "";
         }
         this._modArmorName = param1;
      }
      
      public function isWearingArmor() : Boolean
      {
         return this.armor != ArmorLib.COMFORTABLE_UNDERCLOTHES && !this.armor.isNothing;
      }
      
      public function isWearingBra() : Boolean
      {
         return !this.upperGarment.isNothing;
      }
      
      public function humanForm() : Boolean
      {
         return getStatusValue(StatusEffects.HumanForm,1) == 1;
      }
      
      public function isStancing() : Boolean
      {
         return lowerBody == LowerBody.DRAGON && arms.type == Arms.DRACONIC || lowerBody == LowerBody.HINEZUMI && arms.type == Arms.HINEZUMI || this.isFeralStancing() || this.isSitStancing();
      }
      
      public function isSitStancing() : Boolean
      {
         return lowerBody == LowerBody.LION && arms.type == Arms.LION;
      }
      
      public function isFeralStancing() : Boolean
      {
         return lowerBody == LowerBody.WOLF && arms.type == Arms.WOLF || lowerBody == LowerBody.LION && arms.type == Arms.DISPLACER;
      }
      
      public function isGargoyleStancing() : Boolean
      {
         return (lowerBody == LowerBody.GARGOYLE || lowerBody == LowerBody.GARGOYLE_2) && (arms.type == Arms.GARGOYLE || arms.type == Arms.GARGOYLE_2);
      }
      
      public function haveNaturalArmor() : Boolean
      {
         return hasPerk(PerkLib.ThickSkin) || skin.isFurCovered() || skin.isChitinCovered() || skin.isScaleCovered() || skin.hasBark() || skin.isDragonScaleCovered() || skin.hasBaseOnly(Skin.STONE) || skin.hasBaseOnly(Skin.STEEL) || lowerBody == LowerBody.SANDWORM;
      }
      
      public function meetUnhinderedReq() : Boolean
      {
         return this.armor.hasTag(ItemConstants.A_AGILE) || perkv1(IMutationsLib.LivingWeaponIM) >= 2;
      }
      
      override public function get armorName() : String
      {
         if(this._modArmorName.length > 0)
         {
            return this.modArmorName;
         }
         if(this.armor.name == "nothing" && this.lowerGarmentName != "nothing")
         {
            return this.lowerGarmentName;
         }
         if(this.armor.name == "nothing" && this.lowerGarmentName == "nothing")
         {
            return "gear";
         }
         return this.armor.name;
      }
      
      override public function get armorDef() : Number
      {
         var _loc3_:int = 0;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:int = 0;
         var _loc10_:Number = NaN;
         var _loc1_:int = this.newGamePlusMod() + 1;
         var _loc2_:Number = super.armorDef;
         _loc2_ += this.armor.def;
         _loc2_ += this.upperGarment.armorDef;
         _loc2_ += this.lowerGarment.armorDef;
         if(perkv1(IMutationsLib.LivingWeaponIM) >= 3)
         {
            if(perkv1(IMutationsLib.LivingWeaponIM) >= 4)
            {
               _loc2_ = Math.round(_loc2_ * 1.5);
            }
            else
            {
               _loc2_ = Math.round(_loc2_ * 1.25);
            }
         }
         if(hasPerk(PerkLib.MiracleMetal) && this.armor.name != "Arigean Ne-Class Uniform" && this.armor.name != "Princess Regalia")
         {
            _loc2_ = Math.round(_loc2_ * 0.6);
         }
         if(_loc2_ > 0 && (hasPerk(PerkLib.HistorySmith) || hasPerk(PerkLib.PastLifeSmith)))
         {
            _loc7_ = 1.05;
            if(hasPerk(PerkLib.Tongs))
            {
               _loc7_ += 0.05;
            }
            if(hasPerk(PerkLib.Bellows))
            {
               _loc7_ += 0.05;
            }
            if(hasPerk(PerkLib.Furnace))
            {
               _loc7_ += 0.05;
            }
            if(hasPerk(PerkLib.Hammer))
            {
               _loc7_ += 0.05;
            }
            if(hasPerk(PerkLib.Anvil))
            {
               _loc7_ += 0.05;
            }
            if(hasPerk(PerkLib.Weap0n))
            {
               _loc7_ += 0.05;
            }
            if(hasPerk(PerkLib.Arm0r))
            {
               _loc7_ += 0.05;
            }
            _loc2_ = Math.round(_loc2_ * _loc7_);
            _loc2_ += 1;
         }
         if(hasStatusEffect(StatusEffects.KonstantinArmorPolishing))
         {
            _loc2_ = Math.round(_loc2_ * (1 + statusEffectv2(StatusEffects.KonstantinArmorPolishing) / 100));
            _loc2_ += 1;
         }
         if(hasPerk(PerkLib.ThickSkin))
         {
            if(skin.hasBaseOnly(Skin.STONE) || skin.hasBaseOnly(Skin.STEEL))
            {
               _loc2_ += 10 * _loc1_;
            }
            else
            {
               _loc2_ += 2 * _loc1_;
            }
         }
         var _loc4_:Boolean = skin.isCoverLowMid();
         if(skin.isFurCovered())
         {
            _loc2_ += (_loc4_ ? 1 : 2) * _loc1_;
         }
         if(isGooSkin() && skinAdj == "slimy")
         {
            _loc2_ += 2 * _loc1_;
         }
         if(skin.isChitinCovered())
         {
            _loc2_ += (_loc4_ ? 2 : 4) * _loc1_;
         }
         if(skin.isScaleCovered())
         {
            _loc2_ += (_loc4_ ? 3 : 6) * _loc1_;
         }
         if(skin.hasBark() || skin.isDragonScaleCovered())
         {
            _loc2_ += (_loc4_ ? 4 : 8) * _loc1_;
         }
         if(skin.hasBaseOnly(Skin.STONE) || skin.hasBaseOnly(Skin.STEEL))
         {
            _loc2_ += 10 * _loc1_;
         }
         if(skinAdj == "smooth")
         {
            _loc2_ += 1 * _loc1_;
         }
         if(arms.type == Arms.YETI || arms.type == Arms.USHI_ONI)
         {
            _loc2_ += 1 * _loc1_;
         }
         if(arms.type == Arms.SPIDER || arms.type == Arms.MANTIS || arms.type == Arms.BEE || arms.type == Arms.SALAMANDER || arms.type == Arms.FEY_DRACONIC)
         {
            _loc2_ += 2 * _loc1_;
         }
         if(arms.type == Arms.DRACONIC || arms.type == Arms.JABBERWOCKY || arms.type == Arms.FROSTWYRM || arms.type == Arms.SEA_DRAGON)
         {
            _loc2_ += 3 * _loc1_;
         }
         if(arms.type == Arms.HYDRA || arms.type == Arms.YGGDRASIL)
         {
            _loc2_ += 4 * _loc1_;
         }
         if(tailType == Tail.SPIDER_ADBOMEN || tailType == Tail.MANTIS_ABDOMEN || tailType == Tail.BEE_ABDOMEN || tailType == Tail.FEY_DRACONIC)
         {
            _loc2_ += 2 * _loc1_;
         }
         if(tailType == Tail.DRACONIC)
         {
            _loc2_ += 3 * _loc1_;
         }
         if(tailType == Tail.YGGDRASIL)
         {
            _loc2_ += 4 * _loc1_;
         }
         if(lowerBody == LowerBody.FROSTWYRM)
         {
            _loc2_ += 6 * _loc1_;
         }
         if(lowerBody == LowerBody.YETI)
         {
            _loc2_ += 1 * _loc1_;
         }
         if(lowerBody == LowerBody.CHITINOUS_SPIDER_LEGS || lowerBody == LowerBody.BEE || lowerBody == LowerBody.MANTIS || lowerBody == LowerBody.SALAMANDER || lowerBody == LowerBody.FEY_DRAGON)
         {
            _loc2_ += 2 * _loc1_;
         }
         if(lowerBody == LowerBody.KIRIN || lowerBody == LowerBody.DRAGON || lowerBody == LowerBody.JABBERWOCKY || lowerBody == LowerBody.SEA_DRAGON)
         {
            _loc2_ += 3 * _loc1_;
         }
         if(lowerBody == LowerBody.DRIDER || lowerBody == LowerBody.HYDRA || lowerBody == LowerBody.YGG_ROOT_CLAWS || lowerBody == LowerBody.USHI_ONI)
         {
            _loc2_ += 4 * _loc1_;
         }
         if(rearBody.type == RearBody.YETI_FUR)
         {
            _loc2_ += 4 * _loc1_;
         }
         if(hasPerk(PerkLib.Lycanthropy))
         {
            _loc2_ += 10 * _loc1_;
         }
         if(isGargoyle() && Forgefather.material == "granite")
         {
            if(Forgefather.refinement == 0)
            {
               _loc2_ *= 1.15;
            }
            if(Forgefather.refinement == 1)
            {
               _loc2_ *= 1.25;
            }
            if(Forgefather.refinement == 2 || Forgefather.refinement == 3)
            {
               _loc2_ *= 1.5;
            }
            if(Forgefather.refinement >= 4)
            {
               _loc2_ *= 2;
            }
         }
         if(this.isRace(Races.MUMMY))
         {
            _loc2_ += 50 * _loc1_;
         }
         if(hasPerk(PerkLib.FleshBodyApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc2_ += 4 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc2_ += 4 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc2_ += 4 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodyWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc2_ += 6 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc2_ += 6 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc2_ += 6 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodyElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc2_ += 8 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc2_ += 8 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc2_ += 8 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodyOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodyTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc2_ += 12 * _loc1_;
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc2_ += 15 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc2_ += 15 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc2_ += 15 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc2_ += 20 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc2_ += 20 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc2_ += 20 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc2_ += 25 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc2_ += 25 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc2_ += 25 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc2_ += 30 * _loc1_;
            }
         }
         if(hasPerk(PerkLib.HclassHeavenTribulationSurvivor))
         {
            _loc2_ += 6 * _loc1_;
         }
         if(hasPerk(PerkLib.GclassHeavenTribulationSurvivor))
         {
            _loc2_ += 9 * _loc1_;
         }
         if(hasPerk(PerkLib.FclassHeavenTribulationSurvivor))
         {
            _loc2_ += 12 * _loc1_;
         }
         if(hasPerk(PerkLib.FFclassHeavenTribulationSurvivor))
         {
            _loc2_ += 15 * _loc1_;
         }
         if(hasPerk(PerkLib.EclassHeavenTribulationSurvivor))
         {
            _loc2_ += 18 * _loc1_;
         }
         var _loc5_:int = 0;
         if(hasPerk(PerkLib.Agility))
         {
            if(this.armor.name == "some taur paladin armor" || this.armor.name == "some taur blackguard armor")
            {
               _loc5_ += Math.round(spe / 5);
            }
            else if(this.armorPerk == "Light" || this.armor.name == "some taur armor")
            {
               _loc5_ += Math.round(spe / 10);
            }
            else if(this.armorPerk == "Medium")
            {
               _loc5_ += Math.round(spe / 25);
            }
         }
         if(hasPerk(PerkLib.ArmorMaster) && this.isInHeavyArmor())
         {
            _loc5_ += Math.round(spe / 50);
         }
         if(hasPerk(PerkLib.AyoArmorMaster) && this.isInAyoArmor())
         {
            if(buff("Ayo Armor").isPresent())
            {
               _loc5_ += Math.round(spe / 50);
            }
            else
            {
               _loc5_ += Math.round(spe / 100);
            }
         }
         if(hasPerk(PerkLib.HyperServosMastery) && (this.isInGoblinMech() || this.isInNonGoblinMech()))
         {
            _loc5_ += Math.round(spe / 100);
         }
         if(hasStatusEffect(StatusEffects.PhylacteryEnchantment6))
         {
            _loc8_ = Math.round(inte / 20);
            if(_loc8_ > Math.round(level / 2))
            {
               _loc8_ = Math.round(level / 2);
            }
            _loc5_ += _loc8_;
         }
         _loc2_ += _loc5_;
         var _loc6_:int = 0;
         if(hasPerk(PerkLib.FeralArmor) && this.haveNaturalArmor() && this.armor.hasTag(ItemConstants.A_AGILE))
         {
            _loc6_ += Math.round(tou / 20);
         }
         if(perkv1(IMutationsLib.NukiNutsIM) >= 1)
         {
            _loc6_ += Math.round(ballSize);
         }
         if(perkv1(IMutationsLib.NukiNutsIM) >= 2)
         {
            _loc6_ += Math.round(ballSize);
         }
         if(perkv1(IMutationsLib.NukiNutsIM) >= 3)
         {
            _loc6_ += Math.round(ballSize);
         }
         _loc2_ += _loc6_;
         if(hasPerk(PerkLib.PrestigeJobSentinel) && (this.isInHeavyArmor() || this.isInAyoArmor()))
         {
            _loc2_ += this.armor.def;
         }
         if(hasPerk(PerkLib.ShieldExpertise) && this.shieldName != "nothing" && this.isShieldsForShieldBash())
         {
            if(this.shieldBlock >= 4)
            {
               _loc2_ += Math.round(this.shieldBlock * 0.25);
            }
            else
            {
               _loc2_ += 1;
            }
         }
         if(hasPerk(PerkLib.ChiReflowDefense))
         {
            _loc2_ *= UmasShop.NEEDLEWORK_DEFENSE_DEFENSE_MULTI;
         }
         if(hasPerk(PerkLib.ChiReflowAttack))
         {
            _loc2_ *= UmasShop.NEEDLEWORK_ATTACK_DEFENSE_MULTI;
         }
         if(hasPerk(PerkLib.ToughHide) && this.haveNaturalArmor())
         {
            _loc2_ += 2 * _loc1_;
         }
         if(perkv1(IMutationsLib.PigBoarFatIM) >= 1)
         {
            _loc2_ += 1 * _loc1_;
         }
         if(perkv1(IMutationsLib.PigBoarFatIM) >= 2)
         {
            _loc2_ += 2 * _loc1_;
         }
         if(perkv1(IMutationsLib.PigBoarFatIM) >= 3)
         {
            _loc2_ += 12 * _loc1_;
         }
         if(perkv1(IMutationsLib.HumanFatIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc2_ += 15 * _loc1_;
            if(perkv1(IMutationsLib.HumanFatIM) >= 4)
            {
               _loc2_ += 25 * _loc1_;
            }
         }
         if(hasPerk(PerkLib.GoblinoidBlood) || hasPerk(PerkLib.SelfImprovement))
         {
            _loc9_ = 0;
            if(hasKeyItem("Powboy") >= 0)
            {
               _loc9_ += Math.round(inte / 10);
               if(_loc9_ > 10 * _loc1_)
               {
                  _loc9_ = 10 * _loc1_;
               }
            }
            if(hasKeyItem("M.G.S. bracer") >= 0)
            {
               _loc9_ += Math.round(inte / 10);
               if(_loc9_ > 20 * _loc1_)
               {
                  _loc9_ = 20 * _loc1_;
               }
            }
            _loc2_ += _loc9_;
         }
         if(this.headjewelryName == "Kabuto & Mempo set")
         {
            _loc2_ += 3;
            if(this.armorName == "samurai armor")
            {
               _loc2_ += 4;
            }
         }
         if(this.headjewelryName == "HB helmet")
         {
            _loc2_ += 5;
         }
         if(this.vehiclesName == "Goblin Mech Alpha" || hasPerk(PerkLib.SelfImprovement))
         {
            _loc2_ += 10;
            if(hasKeyItem("Upgraded Armor plating 1.0") >= 0)
            {
               _loc2_ += 5;
            }
            if(hasKeyItem("Upgraded Armor plating 2.0") >= 0)
            {
               _loc2_ += 10;
            }
            if(hasKeyItem("Upgraded Armor plating 3.0") >= 0)
            {
               _loc2_ += 15;
            }
            if(hasKeyItem("Upgraded Armor plating 4.0") >= 0)
            {
               _loc2_ += 20;
            }
            if(hasKeyItem("Upgraded Armor plating 5.0") >= 0)
            {
               _loc2_ += 25;
            }
            if(hasKeyItem("Upgraded Armor plating 6.0") >= 0)
            {
               _loc2_ += 30;
            }
         }
         if(this.vehiclesName == "Goblin Mech Prime")
         {
            _loc2_ += 20;
            if(hasKeyItem("Upgraded Armor plating 1.0") >= 0)
            {
               _loc2_ += 10;
            }
            if(hasKeyItem("Upgraded Armor plating 2.0") >= 0)
            {
               _loc2_ += 20;
            }
            if(hasKeyItem("Upgraded Armor plating 3.0") >= 0)
            {
               _loc2_ += 30;
            }
            if(hasKeyItem("Upgraded Armor plating 4.0") >= 0)
            {
               _loc2_ += 40;
            }
            if(hasKeyItem("Upgraded Armor plating 5.0") >= 0)
            {
               _loc2_ += 50;
            }
            if(hasKeyItem("Upgraded Armor plating 6.0") >= 0)
            {
               _loc2_ += 60;
            }
         }
         if(this.vehiclesName == "Giant Slayer Mech")
         {
            _loc2_ += 20;
            if(hasKeyItem("Upgraded Armor plating 1.0") >= 0)
            {
               _loc2_ += 40;
            }
            if(hasKeyItem("Upgraded Armor plating 2.0") >= 0)
            {
               _loc2_ += 60;
            }
            if(hasKeyItem("Upgraded Armor plating 3.0") >= 0)
            {
               _loc2_ += 80;
            }
            if(hasKeyItem("Upgraded Armor plating 4.0") >= 0)
            {
               _loc2_ += 100;
            }
            if(hasKeyItem("Upgraded Armor plating 5.0") >= 0)
            {
               _loc2_ += 120;
            }
            if(hasKeyItem("Upgraded Armor plating 6.0") >= 0)
            {
               _loc2_ += 140;
            }
         }
         if(this.vehiclesName == "Howling Banshee Mech")
         {
            _loc2_ += 15;
            if(hasKeyItem("HB Armor Plating") >= 0)
            {
               if(keyItemvX("HB Armor Plating",1) == 1)
               {
                  _loc2_ += 15;
               }
               if(keyItemvX("HB Armor Plating",1) == 2)
               {
                  _loc2_ += 25;
               }
               if(keyItemvX("HB Armor Plating",1) == 3)
               {
                  _loc2_ += 35;
               }
               if(keyItemvX("HB Armor Plating",1) == 4)
               {
                  _loc2_ += 45;
               }
               if(keyItemvX("HB Armor Plating",1) == 5)
               {
                  _loc2_ += 55;
               }
               if(keyItemvX("HB Armor Plating",1) == 6)
               {
                  _loc2_ += 65;
               }
               if(keyItemvX("HB Armor Plating",1) == 7)
               {
                  _loc2_ += 75;
               }
            }
         }
         if(buff("SoftIronIgnotPhysicalDefenseBuff").isPresent())
         {
            _loc2_ *= 1.15;
         }
         if(buff("EbonbloomAlloyIngotPhysicalAndMagicDefenseBuff").isPresent())
         {
            _loc2_ *= 1.25;
         }
         if(buff("PsychoBarrier").isPresent())
         {
            _loc10_ = 1.1;
            if(hasPerk(PerkLib.SuperiorPsychicBarrier))
            {
               _loc10_ += 0.2;
            }
            _loc2_ *= _loc10_;
         }
         _loc2_ = Math.round(_loc2_);
         if(hasStatusEffect(StatusEffects.Berzerking) && !hasPerk(PerkLib.ColdFury))
         {
            _loc2_ = 0;
         }
         if(hasStatusEffect(StatusEffects.ChargeArmor) && (!isNaked() || isNaked() && this.haveNaturalArmor() && hasPerk(PerkLib.ImprovingNaturesBlueprintsNaturalArmor)))
         {
            _loc2_ += Math.round(statusEffectv1(StatusEffects.ChargeArmor));
         }
         if(hasStatusEffect(StatusEffects.ArmorPotion) && (!isNaked() || isNaked() && this.haveNaturalArmor() && hasPerk(PerkLib.ImprovingNaturesBlueprintsNaturalArmor)))
         {
            _loc2_ += Math.round(statusEffectv1(StatusEffects.ArmorPotion));
         }
         if(hasStatusEffect(StatusEffects.CompBoostingPCArmorValue))
         {
            _loc2_ += level * 5 * _loc1_;
         }
         if(CombatAbilities.EAspectEarth.isActive())
         {
            _loc2_ += CombatAbilities.EAspectEarth.getBonus();
         }
         if(CombatAbilities.EAspectWood.isActive())
         {
            _loc2_ += CombatAbilities.EAspectWood.getBonus();
         }
         if(CoC.instance.monster.hasStatusEffect(StatusEffects.TailWhip))
         {
            _loc2_ -= CoC.instance.monster.statusEffectv1(StatusEffects.TailWhip);
            if(_loc2_ < 0)
            {
               _loc2_ = 0;
            }
         }
         if(hasStatusEffect(StatusEffects.Lustzerking))
         {
            if(this.jewelryName == "Flame Lizard ring" || this.jewelryName2 == "Flame Lizard ring" || this.jewelryName3 == "Flame Lizard ring" || this.jewelryName4 == "Flame Lizard ring")
            {
               _loc2_ = Math.round(_loc2_ * 1.15);
            }
            else
            {
               _loc2_ = Math.round(_loc2_ * 1.1);
            }
            _loc2_ += 1;
         }
         if(statStore.hasBuff("CrinosShape") && hasPerk(PerkLib.ImprovingNaturesBlueprintsNaturalArmor))
         {
            if(perkv1(IMutationsLib.FerasBirthrightIM) >= 2)
            {
               _loc2_ = Math.round(_loc2_ * 1.2);
               _loc2_ += 2;
            }
            else
            {
               _loc2_ = Math.round(_loc2_ * 1.1);
               _loc2_ += 1;
            }
         }
         if(hasStatusEffect(StatusEffects.TechOverdrive))
         {
            _loc2_ *= 0.5;
         }
         if(hasStatusEffect(StatusEffects.AutomataOverdrive))
         {
            _loc2_ *= 0.8;
         }
         return Math.round(_loc2_);
      }
      
      override public function get armorMDef() : Number
      {
         var _loc2_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         var _loc1_:int = this.newGamePlusMod() + 1;
         _loc2_ = this.armor.mdef;
         _loc2_ += this.upperGarment.armorMDef;
         _loc2_ += this.lowerGarment.armorMDef;
         if(this.armorDef > 0 && (hasPerk(PerkLib.HistorySmith) || hasPerk(PerkLib.PastLifeSmith)))
         {
            _loc5_ = 1.05;
            if(hasPerk(PerkLib.Tongs))
            {
               _loc5_ += 0.05;
            }
            if(hasPerk(PerkLib.Bellows))
            {
               _loc5_ += 0.05;
            }
            if(hasPerk(PerkLib.Furnace))
            {
               _loc5_ += 0.05;
            }
            if(hasPerk(PerkLib.Hammer))
            {
               _loc5_ += 0.05;
            }
            if(hasPerk(PerkLib.Anvil))
            {
               _loc5_ += 0.05;
            }
            if(hasPerk(PerkLib.Weap0n))
            {
               _loc5_ += 0.05;
            }
            if(hasPerk(PerkLib.Arm0r))
            {
               _loc5_ += 0.05;
            }
            _loc2_ = Math.round(_loc2_ * _loc5_);
            _loc2_ += 1;
         }
         if(hasStatusEffect(StatusEffects.KonstantinArmorPolishing))
         {
            _loc2_ = Math.round(_loc2_ * (1 + statusEffectv2(StatusEffects.KonstantinArmorPolishing) / 100));
            _loc2_ += 1;
         }
         if(hasPerk(PerkLib.ThickSkin))
         {
            if(skin.hasBaseOnly(Skin.STONE) || skin.hasBaseOnly(Skin.STEEL))
            {
               _loc2_ += 10 * _loc1_;
            }
            else
            {
               _loc2_ += 2 * _loc1_;
            }
         }
         var _loc3_:Boolean = skin.isCoverLowMid();
         if(skin.isFurCovered())
         {
            _loc2_ += (_loc3_ ? 1 : 2) * _loc1_;
         }
         if(isGooSkin() && skinAdj == "slimy")
         {
            _loc2_ += 2 * _loc1_;
         }
         if(skin.isChitinCovered())
         {
            _loc2_ += (_loc3_ ? 2 : 4) * _loc1_;
         }
         if(skin.isScaleCovered())
         {
            _loc2_ += (_loc3_ ? 3 : 6) * _loc1_;
         }
         if(skin.hasBark() || skin.isDragonScaleCovered())
         {
            _loc2_ += (_loc3_ ? 4 : 8) * _loc1_;
         }
         if(skin.hasBaseOnly(Skin.STONE) || skin.hasBaseOnly(Skin.STEEL))
         {
            _loc2_ += 10 * _loc1_;
         }
         if(arms.type == Arms.YETI || arms.type == Arms.USHI_ONI)
         {
            _loc2_ += 1 * _loc1_;
         }
         if(arms.type == Arms.SPIDER || arms.type == Arms.MANTIS || arms.type == Arms.BEE || arms.type == Arms.SALAMANDER || arms.type == Arms.FEY_DRACONIC)
         {
            _loc2_ += 2 * _loc1_;
         }
         if(arms.type == Arms.DRACONIC || arms.type == Arms.FROSTWYRM)
         {
            _loc2_ += 3 * _loc1_;
         }
         if(arms.type == Arms.HYDRA || arms.type == Arms.YGGDRASIL)
         {
            _loc2_ += 4 * _loc1_;
         }
         if(tailType == Tail.SPIDER_ADBOMEN || tailType == Tail.MANTIS_ABDOMEN || tailType == Tail.BEE_ABDOMEN || tailType == Tail.FEY_DRACONIC)
         {
            _loc2_ += 2 * _loc1_;
         }
         if(tailType == Tail.DRACONIC)
         {
            _loc2_ += 3 * _loc1_;
         }
         if(tailType == Tail.YGGDRASIL)
         {
            _loc2_ += 4 * _loc1_;
         }
         if(tailType == LowerBody.FROSTWYRM)
         {
            _loc2_ += 6 * _loc1_;
         }
         if(lowerBody == LowerBody.YETI)
         {
            _loc2_ += 1 * _loc1_;
         }
         if(lowerBody == LowerBody.CHITINOUS_SPIDER_LEGS || lowerBody == LowerBody.BEE || lowerBody == LowerBody.MANTIS || lowerBody == LowerBody.SALAMANDER || lowerBody == LowerBody.FEY_DRAGON)
         {
            _loc2_ += 2 * _loc1_;
         }
         if(lowerBody == LowerBody.KIRIN || lowerBody == LowerBody.DRAGON || lowerBody == LowerBody.JABBERWOCKY || lowerBody == LowerBody.SEA_DRAGON)
         {
            _loc2_ += 3 * _loc1_;
         }
         if(lowerBody == LowerBody.DRIDER || lowerBody == LowerBody.YGG_ROOT_CLAWS || lowerBody == LowerBody.USHI_ONI)
         {
            _loc2_ += 4 * _loc1_;
         }
         if(hasPerk(PerkLib.Vulpesthropy))
         {
            _loc2_ += 10 * _loc1_;
         }
         if(isGargoyle() && Forgefather.material == "alabaster")
         {
            if(Forgefather.refinement == 0)
            {
               _loc2_ *= 1.15;
            }
            if(Forgefather.refinement == 1)
            {
               _loc2_ *= 1.25;
            }
            if(Forgefather.refinement == 2 || Forgefather.refinement == 3)
            {
               _loc2_ *= 1.5;
            }
            if(Forgefather.refinement >= 4)
            {
               _loc2_ *= 2;
            }
         }
         if(hasPerk(PerkLib.FleshBodyApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc2_ += 4 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc2_ += 4 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc2_ += 4 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodyWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc2_ += 6 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc2_ += 6 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc2_ += 6 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodyElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc2_ += 8 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc2_ += 8 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc2_ += 8 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodyOverlordStage))
         {
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodyTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc2_ += 12 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc2_ += 10 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc2_ += 15 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc2_ += 15 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc2_ += 15 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc2_ += 20 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc2_ += 20 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc2_ += 20 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDOverlordStage))
         {
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc2_ += 25 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc2_ += 25 * _loc1_ * this.humanBodyCultivators();
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc2_ += 25 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.FleshBodySoDTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc2_ += 30 * _loc1_ * this.humanBodyCultivators();
            }
         }
         if(hasPerk(PerkLib.HclassHeavenTribulationSurvivor))
         {
            _loc2_ += 4 * _loc1_;
         }
         if(hasPerk(PerkLib.GclassHeavenTribulationSurvivor))
         {
            _loc2_ += 6 * _loc1_;
         }
         if(hasPerk(PerkLib.FclassHeavenTribulationSurvivor))
         {
            _loc2_ += 8 * _loc1_;
         }
         if(hasPerk(PerkLib.FFclassHeavenTribulationSurvivor))
         {
            _loc2_ += 10 * _loc1_;
         }
         if(hasPerk(PerkLib.EclassHeavenTribulationSurvivor))
         {
            _loc2_ += 12 * _loc1_;
         }
         var _loc4_:int = 0;
         if(hasPerk(PerkLib.Agility))
         {
            if(this.armor.name == "some taur paladin armor" || this.armor.name == "some taur blackguard armor")
            {
               _loc4_ += Math.round(spe / 5);
            }
            else if(this.armorPerk == "Light" || this.armor.name == "some taur armor")
            {
               _loc4_ += Math.round(spe / 10);
            }
            else if(this.armorPerk == "Medium")
            {
               _loc4_ += Math.round(spe / 25);
            }
         }
         if(hasPerk(PerkLib.ArmorMaster) && this.isInHeavyArmor())
         {
            _loc4_ += Math.round(spe / 50);
         }
         if(hasPerk(PerkLib.AyoArmorMaster) && this.isInAyoArmor())
         {
            if(buff("Ayo Armor").isPresent())
            {
               _loc4_ += Math.round(spe / 50);
            }
            else
            {
               _loc4_ += Math.round(spe / 100);
            }
         }
         if(hasPerk(PerkLib.HyperServosMastery) && (this.isInGoblinMech() || this.isInNonGoblinMech()))
         {
            _loc4_ += Math.round(spe / 100);
         }
         if(hasStatusEffect(StatusEffects.PhylacteryEnchantment6))
         {
            _loc6_ = Math.round(inte / 20);
            if(_loc6_ > Math.round(level / 2))
            {
               _loc6_ = Math.round(level / 2);
            }
            _loc4_ += _loc6_;
         }
         _loc2_ += _loc4_;
         if(hasPerk(PerkLib.ToughHide) && this.haveNaturalArmor())
         {
            _loc2_ += 1 * _loc1_;
         }
         if(hasPerk(PerkLib.MageslayingBeast) && (isNaked() || this.armor.hasTag(ItemConstants.A_REVEALING)))
         {
            if(speStat.core.value >= 100)
            {
               _loc2_ += 40;
            }
            else
            {
               _loc2_ += Math.round(speStat.core.value / 100 * 40);
            }
         }
         if(perkv1(IMutationsLib.PigBoarFatIM) >= 1)
         {
            _loc2_ += 1 * _loc1_;
         }
         if(perkv1(IMutationsLib.PigBoarFatIM) >= 2)
         {
            _loc2_ += 2 * _loc1_;
         }
         if(perkv1(IMutationsLib.PigBoarFatIM) >= 3)
         {
            _loc2_ += 12 * _loc1_;
         }
         if(perkv1(IMutationsLib.HumanFatIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc2_ += 15 * _loc1_;
            if(perkv1(IMutationsLib.HumanFatIM) >= 4)
            {
               _loc2_ += 25 * _loc1_;
            }
         }
         if(hasPerk(PerkLib.GoblinoidBlood) || hasPerk(PerkLib.SelfImprovement))
         {
            _loc7_ = 0;
            if(hasKeyItem("Powboy") >= 0)
            {
               _loc7_ += Math.round(inte / 10);
               if(_loc7_ > 10 * _loc1_)
               {
                  _loc7_ = 10 * _loc1_;
               }
            }
            if(hasKeyItem("M.G.S. bracer") >= 0)
            {
               _loc7_ += Math.round(inte / 10);
               if(_loc7_ > 20 * _loc1_)
               {
                  _loc7_ = 20 * _loc1_;
               }
            }
            _loc2_ += _loc7_;
         }
         if(this.headjewelryName == "HB helmet")
         {
            _loc2_ += 4;
         }
         if(this.vehiclesName == "Goblin Mech Alpha" || hasPerk(PerkLib.SelfImprovement))
         {
            _loc2_ += 10;
            if(hasKeyItem("Upgraded Armor plating 1.0") >= 0)
            {
               _loc2_ += 5;
            }
            if(hasKeyItem("Upgraded Armor plating 2.0") >= 0)
            {
               _loc2_ += 10;
            }
            if(hasKeyItem("Upgraded Armor plating 3.0") >= 0)
            {
               _loc2_ += 15;
            }
            if(hasKeyItem("Upgraded Armor plating 4.0") >= 0)
            {
               _loc2_ += 20;
            }
            if(hasKeyItem("Upgraded Armor plating 5.0") >= 0)
            {
               _loc2_ += 25;
            }
            if(hasKeyItem("Upgraded Armor plating 6.0") >= 0)
            {
               _loc2_ += 30;
            }
         }
         if(this.vehiclesName == "Goblin Mech Prime")
         {
            _loc2_ += 20;
            if(hasKeyItem("Upgraded Armor plating 1.0") >= 0)
            {
               _loc2_ += 10;
            }
            if(hasKeyItem("Upgraded Armor plating 2.0") >= 0)
            {
               _loc2_ += 20;
            }
            if(hasKeyItem("Upgraded Armor plating 3.0") >= 0)
            {
               _loc2_ += 30;
            }
            if(hasKeyItem("Upgraded Armor plating 4.0") >= 0)
            {
               _loc2_ += 40;
            }
            if(hasKeyItem("Upgraded Armor plating 5.0") >= 0)
            {
               _loc2_ += 50;
            }
            if(hasKeyItem("Upgraded Armor plating 6.0") >= 0)
            {
               _loc2_ += 60;
            }
         }
         if(this.vehiclesName == "Giant Slayer Mech")
         {
            _loc2_ += 20;
            if(hasKeyItem("Upgraded Leather Insulation 1.0") >= 0)
            {
               _loc2_ += 40;
            }
            if(hasKeyItem("Upgraded Leather Insulation 2.0") >= 0)
            {
               _loc2_ += 60;
            }
            if(hasKeyItem("Upgraded Leather Insulation 3.0") >= 0)
            {
               _loc2_ += 80;
            }
         }
         if(this.vehiclesName == "Howling Banshee Mech")
         {
            _loc2_ += 15;
            if(hasKeyItem("HB Leather Insulation") >= 0)
            {
               if(keyItemvX("HB Leather Insulation",2) == 1)
               {
                  _loc2_ += 15;
               }
               if(keyItemvX("HB Leather Insulation",2) == 2)
               {
                  _loc2_ += 25;
               }
               if(keyItemvX("HB Leather Insulation",2) == 3)
               {
                  _loc2_ += 35;
               }
               if(keyItemvX("HB Leather Insulation",2) == 4)
               {
                  _loc2_ += 45;
               }
               if(keyItemvX("HB Leather Insulation",2) == 5)
               {
                  _loc2_ += 55;
               }
               if(keyItemvX("HB Leather Insulation",2) == 6)
               {
                  _loc2_ += 65;
               }
               if(keyItemvX("HB Leather Insulation",2) == 7)
               {
                  _loc2_ += 75;
               }
            }
         }
         if(buff("LightBronzeBarMagicDefenseAndPoisonResistanceBuff").isPresent())
         {
            _loc2_ *= 1.15;
         }
         if(buff("EbonbloomAlloyIngotPhysicalAndMagicDefenseBuff").isPresent())
         {
            _loc2_ *= 1.25;
         }
         if(buff("PsychoBarrier").isPresent())
         {
            _loc8_ = 1.1;
            if(hasPerk(PerkLib.SuperiorPsychicBarrier))
            {
               _loc8_ += 0.2;
            }
            _loc2_ *= _loc8_;
         }
         _loc2_ = Math.round(_loc2_);
         if(hasPerk(PerkLib.MiracleMetal))
         {
            _loc2_ += Math.round((this.armorDef - this.armor.def - this.upperGarment.armorDef - this.lowerGarment.armorDef) * 0.35);
         }
         if(hasStatusEffect(StatusEffects.Berzerking) && !hasPerk(PerkLib.ColderFury))
         {
            _loc2_ = 0;
         }
         if(hasStatusEffect(StatusEffects.Lustzerking) && !hasPerk(PerkLib.ColderLust))
         {
            _loc2_ = 0;
         }
         if(CombatAbilities.EAspectEarth.isActive())
         {
            _loc2_ += CombatAbilities.EAspectEarth.getBonus();
         }
         if(CombatAbilities.EAspectWood.isActive())
         {
            _loc2_ += CombatAbilities.EAspectWood.getBonus();
         }
         return Math.round(_loc2_);
      }
      
      public function get armorBaseDef() : Number
      {
         return this.armor.def;
      }
      
      override public function get armorPerk() : String
      {
         return this.armor.perk;
      }
      
      override public function get armorValue() : Number
      {
         return this.armor.value;
      }
      
      public function haveWingsForWingSlap() : Boolean
      {
         return Boolean(Arms.Types[arms.type].wingSlap) || Boolean(Wings.Types[wings.type].wingSlap);
      }
      
      public function thirdtierWingsForWingSlap() : Boolean
      {
         return wings.type == Wings.BAT_LIKE_LARGE_2 || wings.type == Wings.DRACONIC_HUGE || wings.type == Wings.YGGDRASIL_HUGE_2;
      }
      
      public function fourthtierWingsForWingSlap() : Boolean
      {
         return wings.type == Wings.YGGDRASIL_HUGE_3;
      }
      
      public function fifthtierWingsForWingSlap() : Boolean
      {
         return wings.type == Wings.YGGDRASIL_HUGE_4;
      }
      
      public function haveNaturalClaws() : Boolean
      {
         return Boolean(Arms.Types[arms.type].claw) || Boolean(Arms.Types[arms.type].armSlam) || Boolean(Arms.Types[arms.type].scythe) || LowerBody.hasClaws(this);
      }
      
      public function haveNaturalClawsTypeWeapon() : Boolean
      {
         return this.weaponName == "gauntlet with claws" || this.weaponName == "gauntlet with an aphrodisiac-coated claws" || this.weaponName == "Venoclaw" || this.weaponName == "hooked gauntlets" || this.hasAetherTwinsTier1() || this.hasAetherTwinsTier2() || this.weaponName == "moonlight claws" || this.weaponName == "blizzard claws";
      }
      
      public function haveWeaponAllowingClaws() : Boolean
      {
         return this.weaponName == "black cat glove";
      }
      
      public function isUnarmedCombat() : Boolean
      {
         return flags[kFLAGS.FERAL_COMBAT_MODE] != 1 && this.isFistOrFistWeapon();
      }
      
      public function isFeralCombat() : Boolean
      {
         return flags[kFLAGS.FERAL_COMBAT_MODE] == 1 && this.hasAllRizzForFeral() || statStore.hasBuff("Atavism");
      }
      
      public function hasAllRizzForFeral() : Boolean
      {
         return (this.weaponName == "fists" || this.haveWeaponAllowingClaws() || this.weapon == game.weapons.CATGLOV) && this.haveNaturalClaws() || this.haveNaturalClawsTypeWeapon() || this.hasNaturalWeapons();
      }
      
      public function hasNaturalWeapons() : Boolean
      {
         return this.haveNaturalClaws() || this.hasABiteAttack() || this.hasATongueSnapAttack() || this.hasAWingAttack() || this.hasAGoreAttack() || this.hasATailSlapAttack() || this.hasTalonsAttack() || this.hasTentacleAttacks() || isAlraune() || isTaur();
      }
      
      public function hasABiteAttack() : Boolean
      {
         return Face.Types[faceType].bite || lowerBody == LowerBody.HYDRA || isSandWorm() || this.hasATailBiteAttack();
      }
      
      public function hasATongueSnapAttack() : Boolean
      {
         return tongue.type == Tongue.CHAMELEON;
      }
      
      public function hasAWingAttack() : Boolean
      {
         return Boolean(Wings.Types[wings.type].wingSlap) || wings.type == Wings.THUNDEROUS_AURA || wings.type == Wings.WINDY_AURA;
      }
      
      public function hasAGoreAttack() : Boolean
      {
         return Horns.Types[horns.type].gore;
      }
      
      public function hasATailSlapAttack() : Boolean
      {
         return Boolean(Tail.Types[tail.type].tailSlam) || Boolean(Tail.Types[tail.type].stinger) || Boolean(Tail.Types[tail.type].Energy) || LowerBody.canTailSlam(this);
      }
      
      public function hasATailBiteAttack() : Boolean
      {
         return Tail.Types[tail.type].bite;
      }
      
      public function hasTalonsAttack() : Boolean
      {
         return LowerBody.hasTalons(this);
      }
      
      public function hasTentacleAttacks() : Boolean
      {
         return LowerBody.hasTentacles(this) || hasPerk(PerkLib.MorphicWeaponry);
      }
      
      public function hasAetherTwinsTier1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Gauntlets";
      }
      
      public function hasAetherTwinsTier2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Sky-tier Gauntlets";
      }
      
      public function hasAetherTwinsTier3() : Boolean
      {
         return this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Greatsword and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Axe and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Katana and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Spear and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Huge Warhammer and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Whip and Large Shield");
      }
      
      public function hasAetherTwinsTierWeapon() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dagger and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Daggers");
      }
      
      public function hasAetherTwinsTierWeapon2() : Boolean
      {
         return this.shield == game.shields.AETHERS && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Daggers";
      }
      
      public function hasAetherTwinsTierWeaponMSword() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Sword and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Swords");
      }
      
      public function hasAetherTwinsTierWeaponMAxe() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Axe and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Axes");
      }
      
      public function hasAetherTwinsTierWeaponMRapier() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Rapier and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Rapiers");
      }
      
      public function hasAetherTwinsTierWeaponMSpear() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Spear and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Spears");
      }
      
      public function hasAetherTwinsTierWeaponMMace() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Mace and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Maces");
      }
      
      public function hasAetherTwinsTierWeaponMWhip() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Whip and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Whips");
      }
      
      public function hasAetherTwinsTierWeaponLSword() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Greatsword and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Greatswords");
      }
      
      public function hasAetherTwinsTierWeaponLAxe() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Axe and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Axes");
      }
      
      public function hasAetherTwinsTierWeaponKatana() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Katana and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Katanas");
      }
      
      public function hasAetherTwinsTierWeaponLSpear() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Spear and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Spears");
      }
      
      public function hasAetherTwinsTierWeaponHWarhammer() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Huge Warhammer and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Huge Warhammers");
      }
      
      public function hasAetherTwinsTierWeaponLWhip() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Whip and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Whips");
      }
      
      public function hasAetherTwinsTierWeaponLScythe() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Scythe and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Scythes");
      }
      
      public function hasAetherTwinsTierWeaponLStaff() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Staff and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Staffs");
      }
      
      public function hasAetherTwinsTierShield() : Boolean
      {
         return this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dagger and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Daggers");
      }
      
      public function hasAetherTwinsTierS1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dagger and Shield";
      }
      
      public function hasAetherTwinsTierS2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Daggers";
      }
      
      public function hasAetherTwinsTierMedium1() : Boolean
      {
         return this.hasAetherTwinsTierMS1() || this.hasAetherTwinsTierMA1() || this.hasAetherTwinsTierMR1() || this.hasAetherTwinsTierMSp1() || this.hasAetherTwinsTierMM1() || this.hasAetherTwinsTierMW1();
      }
      
      public function hasAetherTwinsTierMedium2() : Boolean
      {
         return this.hasAetherTwinsTierMS2() || this.hasAetherTwinsTierMA2() || this.hasAetherTwinsTierMR2() || this.hasAetherTwinsTierMSp2() || this.hasAetherTwinsTierMM2() || this.hasAetherTwinsTierMW2();
      }
      
      public function hasAetherTwinsTierMS1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Sword and Shield";
      }
      
      public function hasAetherTwinsTierMS2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Swords";
      }
      
      public function hasAetherTwinsTierMA1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Axe and Shield";
      }
      
      public function hasAetherTwinsTierMA2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Axes";
      }
      
      public function hasAetherTwinsTierMR1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Rapier and Shield";
      }
      
      public function hasAetherTwinsTierMR2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Rapiers";
      }
      
      public function hasAetherTwinsTierMSp1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Spear and Shield";
      }
      
      public function hasAetherTwinsTierMSp2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Spears";
      }
      
      public function hasAetherTwinsTierMM1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Mace and Shield";
      }
      
      public function hasAetherTwinsTierMM2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Maces";
      }
      
      public function hasAetherTwinsTierMW1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Whip and Shield";
      }
      
      public function hasAetherTwinsTierMW2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Whips";
      }
      
      public function hasAetherTwinsTierLarge1() : Boolean
      {
         return this.hasAetherTwinsTierLS1() || this.hasAetherTwinsTierLA1() || this.hasAetherTwinsTierLK1() || this.hasAetherTwinsTierLSp1() || this.hasAetherTwinsTierLH1() || this.hasAetherTwinsTierLW1() || this.hasAetherTwinsTierLSc1() || this.hasAetherTwinsTierLSt1();
      }
      
      public function hasAetherTwinsTierLarge2() : Boolean
      {
         return this.hasAetherTwinsTierLS2() || this.hasAetherTwinsTierLA2() || this.hasAetherTwinsTierLK2() || this.hasAetherTwinsTierLSp2() || this.hasAetherTwinsTierLH2() || this.hasAetherTwinsTierLW2() || this.hasAetherTwinsTierLSc2() || this.hasAetherTwinsTierLSt2();
      }
      
      public function hasAetherTwinsTierLS1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Greatsword and Large Shield";
      }
      
      public function hasAetherTwinsTierLS2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Greatswords";
      }
      
      public function hasAetherTwinsTierLA1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Axe and Large Shield";
      }
      
      public function hasAetherTwinsTierLA2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Axes";
      }
      
      public function hasAetherTwinsTierLK1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Katana and Shield";
      }
      
      public function hasAetherTwinsTierLK2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Katanas";
      }
      
      public function hasAetherTwinsTierLSp1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Spear and Large Shield";
      }
      
      public function hasAetherTwinsTierLSp2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Spears";
      }
      
      public function hasAetherTwinsTierLH1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Huge Warhammer and Large Shield";
      }
      
      public function hasAetherTwinsTierLH2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Huge Warhammers";
      }
      
      public function hasAetherTwinsTierLW1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Whip and Large Shield";
      }
      
      public function hasAetherTwinsTierLW2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Whips";
      }
      
      public function hasAetherTwinsTierLSc1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Scythe and Large Shield";
      }
      
      public function hasAetherTwinsTierLSc2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Scythes";
      }
      
      public function hasAetherTwinsTierLSt1() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Staff and Large Shield";
      }
      
      public function hasAetherTwinsTierLSt2() : Boolean
      {
         return this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Staffs";
      }
      
      public function hasAetherTwinsTierLeftDagger() : Boolean
      {
         return this.shield == game.shields.AETHERS && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Daggers";
      }
      
      public function hasAetherTwinsTierLeftSword() : Boolean
      {
         return this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Swords" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Greatswords");
      }
      
      public function hasAetherTwinsTierLeftAxe() : Boolean
      {
         return this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Axes" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Axes");
      }
      
      public function hasAetherTwinsTierLeftRapier() : Boolean
      {
         return this.shield == game.shields.AETHERS && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Rapiers";
      }
      
      public function hasAetherTwinsTierLeftKatana() : Boolean
      {
         return this.shield == game.shields.AETHERS && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Katanas";
      }
      
      public function hasAetherTwinsTierLeftSpear() : Boolean
      {
         return this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Spears" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Spears");
      }
      
      public function hasAetherTwinsTierLeftMace() : Boolean
      {
         return this.shield == game.shields.AETHERS && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Maces";
      }
      
      public function hasAetherTwinsTierLeftHammer() : Boolean
      {
         return this.shield == game.shields.AETHERS && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Huge Warhammers";
      }
      
      public function hasAetherTwinsTierLeftWhip() : Boolean
      {
         return this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Whips" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Whips");
      }
      
      public function hasAetherTwinsTierLeftScythe() : Boolean
      {
         return this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Scythes" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Scythes");
      }
      
      public function hasAetherTwinsTierLeftStaff() : Boolean
      {
         return this.shield == game.shields.AETHERS && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Staffs";
      }
      
      public function hasAetherTwinsTierLeftShield() : Boolean
      {
         return this.shield == game.shields.AETHERS && AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dagger and Shield";
      }
      
      public function hasAetherTwinsTierLeftMediumShield() : Boolean
      {
         return this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Sword and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Axe and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Rapier and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Spear and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Mace and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Whip and Shield");
      }
      
      public function hasAetherTwinsTierLeftLargeShield() : Boolean
      {
         return this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Greatsword and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Axe and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Katana and Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Spear and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Huge Warhammer and Large Shield" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Large Whip and Large Shield");
      }
      
      public function hasAetherTwinsLargerThenMediumSizedDexTwin() : Boolean
      {
         return this.weapon == game.weapons.AETHERD && (AetherTwinsFollowers.AetherTwinsShape == "Sky-tier Gauntlets" || this.hasAetherTwinsTierLarge1() || this.hasAetherTwinsTierLarge2());
      }
      
      public function isGoblinoid(param1:Boolean = true) : Boolean
      {
         return this.isRace(Races.GOBLIN,1,param1) || this.isRace(Races.GREMLIN,1,param1);
      }
      
      public function isSlime() : Boolean
      {
         return hasPerk(PerkLib.DarkSlimeCore) || hasPerk(PerkLib.SlimeCore);
      }
      
      public function isHarpy() : Boolean
      {
         return this.isRace(Races.HARPY) || this.isRace(Races.THUNDERBIRD) || this.isRace(Races.PHOENIX);
      }
      
      public function isWerebeast() : Boolean
      {
         return this.isRace(Races.WEREWOLF) || this.isRace(Races.WERESHARK);
      }
      
      public function isNightCreature() : Boolean
      {
         return this.isRace(Races.VAMPIRE) || this.isRace(Races.BAT) || this.isRace(Races.JIANGSHI) || this.isRace(Races.DRACULA);
      }
      
      public function hasDarkVision() : Boolean
      {
         return Boolean(Eyes.Types[eyes.type].Darkvision) || hasPerk(IMutationsLib.HumanEyesIM) && perkv1(IMutationsLib.HumanEyesIM) >= 4;
      }
      
      public function isHavingEnhancedHearing() : Boolean
      {
         return ears.type == Ears.ELVEN;
      }
      
      public function isTechSavvyPC() : Boolean
      {
         return this.isGoblinoid() || hasPerk(IMutationsLib.HumanSmartsIM) && perkv1(IMutationsLib.HumanSmartsIM) >= 2 || this.isRace(Races.WEREFOX);
      }
      
      public function isTechWeapons() : Boolean
      {
         return this.weapon.isTechWeapon();
      }
      
      public function isAbleToOneHandWieldLargeWeapon() : Boolean
      {
         return hasPerk(PerkLib.GigantGrip) || hasPerk(PerkLib.ExoGiantsGrip) && this.isInAyoArmor() && buff("Ayo Armor").isPresent() || this.hasAetherTwinsLargerThenMediumSizedDexTwin();
      }
      
      public function isAbleToOneHandWieldMassiveWeapon() : Boolean
      {
         return hasPerk(PerkLib.TitanGrip);
      }
      
      public function isAbleToTwoHandWieldMassiveWeapon() : Boolean
      {
         return hasPerk(PerkLib.GigantGrip) || hasPerk(PerkLib.ExoGiantsGrip) && this.isInAyoArmor() && buff("Ayo Armor").isPresent();
      }
      
      public function isAbleToTwoHandWieldMassiveWeaponWithFourArms() : Boolean
      {
         return hasPerk(PerkLib.GigantGripSu) && hasFourArms();
      }
      
      public function isWeaponForWhirlwind() : Boolean
      {
         return this.weapon.isSwordType() || this.weaponOff.isSwordType() || this.weapon.isAxeType() || this.weaponOff.isAxeType() || this.weapon.isWhirlwind() || this.hasAetherTwinsTierLH1() || this.hasAetherTwinsTierLH2();
      }
      
      public function isWeaponsForWhipping() : Boolean
      {
         return this.weapon.isWhipping() || this.hasAetherTwinsTierMW1() || this.hasAetherTwinsTierMW2();
      }
      
      public function isOneHandedWeapons() : Boolean
      {
         return !this.weapon.isDualWielded() && this.weapon.size < ItemConstants.WSZ_LARGE && this.weapon != game.weapons.DAISHO && !this.weapon.isStaffType();
      }
      
      public function isLowGradeWrathWeapon() : Boolean
      {
         return this.weapon.isLGWrath() || this.weapon == game.weapons.ANGSTD1 || this.weaponRange == game.weaponsrange.B_F_BOW || this.weaponRange == game.weaponsrange.SAGITTB || this.hasAetherTwinsTier2() || this.hasAetherTwinsTierS1();
      }
      
      public function isDualLowGradeWrathWeapon() : Boolean
      {
         return this.weapon == game.weapons.DBFSWO || this.weapon == game.weapons.ANGSTD || this.weapon == game.weapons.DBFWHIP || this.hasAetherTwinsTierS2();
      }
      
      public function isMidGradeWrathWeapon() : Boolean
      {
         return this.weapon.isMGWrath() || this.weapon == game.weapons.NTWHIP || this.hasAetherTwinsTierMedium1() || this.hasAetherTwinsTierLarge1();
      }
      
      public function isDualMidGradeWrathWeapon() : Boolean
      {
         return this.weapon == game.weapons.ASTERIUS || this.hasAetherTwinsTierMedium2() || this.hasAetherTwinsTierLarge2();
      }
      
      public function isWrathWeaponMain() : Boolean
      {
         return this.weapon.isLGWrath() || this.weapon.isMGWrath();
      }
      
      public function isDualWrathWeaponMain() : Boolean
      {
         return this.weapon.isLGWrath() || this.weapon.isMGWrath();
      }
      
      public function isWrathWeaponOff() : Boolean
      {
         return this.weaponOff.isLGWrath() || this.weaponOff.isMGWrath();
      }
      
      public function isDualWrathWeaponOff() : Boolean
      {
         return this.weaponOff.isLGWrath() || this.weaponOff.isMGWrath();
      }
      
      public function isHavingFreeOffHand() : Boolean
      {
         return !this.isShieldsForShieldBash() && this.shield != game.shields.BATTNET && this.shield != game.shields.Y_U_PAN && (this.weaponOff.isNothing || this.weapon == game.weapons.CATGLOV);
      }
      
      public function isNotHavingShieldCuzPerksNotWorkingOtherwise() : Boolean
      {
         return this.shield.isNothing || this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Daggers" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Swords" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Axes" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Rapiers" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Spears" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Maces" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Whips" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Greatswords" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dual Large Axes");
      }
      
      public function isFistOrFistWeapon() : Boolean
      {
         return this.weaponName == "fists" || this.isGauntletWeapon();
      }
      
      public function isGauntletWeapon() : Boolean
      {
         return this.weapon.isGauntletType() || (this.hasAetherTwinsTier1() || this.hasAetherTwinsTier2()) || this.weapon == game.weapons.CATGLOV && flags[kFLAGS.FERAL_COMBAT_MODE] != 1;
      }
      
      public function isLargeGauntletWeapon() : Boolean
      {
         return this.hasAetherTwinsTier2() || this.weapon == game.weapons.BFGAUNT;
      }
      
      public function isPolearmTypeWeapon() : Boolean
      {
         return this.weapon.isPolearmType();
      }
      
      public function isSpearTypeWeapon() : Boolean
      {
         return this.weapon.isSpearType() || this.isStaffTypeWeapon() && hasPerk(PerkLib.Shillelagh);
      }
      
      public function isDaggerTypeWeapon() : Boolean
      {
         return this.weapon.isDaggerType();
      }
      
      public function isStaffTypeWeapon() : Boolean
      {
         return this.weapon.isStaffType();
      }
      
      public function isWhipTypeWeapon() : Boolean
      {
         return this.weapon.isWhipType();
      }
      
      public function isPartiallyStaffTypeWeapon() : Boolean
      {
         return this.weapon.isStaffPart() || this.weapon == game.weapons.DEMSCYT || this.weapon == game.weapons.LHSCYTH || this.hasAetherTwinsTierS1() || this.hasAetherTwinsTierS2();
      }
      
      public function haveWeaponForSneakAttack() : Boolean
      {
         return this.weapon.isSingleSmall() || this.weapon.isDualSmall() || this.weaponOff.isSingleSmall() || this.weaponOff.isDualSmall();
      }
      
      public function haveWeaponForSneakAttackRange() : Boolean
      {
         return this.weaponRangePerk == "Bow" || this.weaponRange == game.weaponsrange.M1CERBE || this.weaponRange == game.weaponsrange.TM1CERB || this.weaponRange == game.weaponsrange.SNIPPLE;
      }
      
      public function haveThrowableMeleeWeapon() : Boolean
      {
         return this.weapon.isThrown() || this.hasAetherTwinsTierS1() || this.hasAetherTwinsTierS2() || this.hasAetherTwinsTierLA1() || this.hasAetherTwinsTierLA2();
      }
      
      public function haveWeaponForCleave() : Boolean
      {
         return this.weapon.isAxeType() || this.weaponOff.isAxeType() || this.weapon.isSwordType() || this.weaponOff.isSwordType() || this.weapon.isDuelingType() || this.weaponOff.isDuelingType();
      }
      
      public function noMultishootFirearms() : Boolean
      {
         return this.weaponRange == game.weaponsrange.TRFATBI;
      }
      
      public function isInHeavyArmor() : Boolean
      {
         return this.armorPerk == "Heavy" || this.armor.name == "Drider-weave Armor";
      }
      
      public function isInAyoArmor() : Boolean
      {
         return this.armorPerk == "Light Ayo" || this.armorPerk == "Heavy Ayo" || this.armorPerk == "Ultra Heavy Ayo";
      }
      
      public function isInGoblinMech() : Boolean
      {
         return this.vehicles == game.vehicles.GOBMALP || this.vehicles == game.vehicles.GOBMPRI || this.vehicles == game.vehicles.GS_MECH;
      }
      
      public function isUsingGoblinMechFriendlyFirearms() : Boolean
      {
         return this.weaponRange == game.weaponsrange.ADBSCAT || this.weaponRange == game.weaponsrange.ADBSHOT || this.weaponRange == game.weaponsrange.BLUNDER || this.weaponRange == game.weaponsrange.DESEAGL || this.weaponRange == game.weaponsrange.TDEEAGL || this.weaponRange == game.weaponsrange.DUEL_P_ || this.weaponRange == game.weaponsrange.FLINTLK || this.weaponRange == game.weaponsrange.HARPGUN || this.weaponRange == game.weaponsrange.IVIARG_ || this.weaponRange == game.weaponsrange.M1CERBE || this.weaponRange == game.weaponsrange.TM1CERB || this.weaponRange == game.weaponsrange.TOUHOM3 || this.weaponRange == game.weaponsrange.TWINGRA || this.weaponRange == game.weaponsrange.TDPISTO || this.weaponRange == game.weaponsrange.DPISTOL || this.weaponRange == game.weaponsrange.ENERGYG || this.weaponRange == game.weaponsrange.TENERGYG;
      }
      
      public function isUsingMechMeleeWeapons() : Boolean
      {
         return this.weapon == game.weapons.RIPPER1 || this.weapon == game.weapons.TRIPPER1 || this.weapon == game.weapons.RIPPER2 || this.weapon == game.weapons.TRIPPER2 || this.weapon == game.weapons.MACGRSW || this.weapon == game.weapons.TMACGRSW || this.weapon == game.weapons.MACSPEA || this.weapon == game.weapons.TMACSPEA;
      }
      
      public function isInNonGoblinMech() : Boolean
      {
         return this.vehicles == game.vehicles.HB_MECH;
      }
      
      public function isUsingHowlingBansheeMechFriendlyRangeWeapons() : Boolean
      {
         return this.weaponRangePerk == "Bow" || this.weaponRangePerk == "Crossbow";
      }
      
      public function companionsInPCParty() : Boolean
      {
         return flags[kFLAGS.PLAYER_COMPANION_0] != "" || flags[kFLAGS.PLAYER_COMPANION_1] != "" || flags[kFLAGS.PLAYER_COMPANION_2] != "" || flags[kFLAGS.PLAYER_COMPANION_3] != "";
      }
      
      public function companionsInPcPartyCount() : Number
      {
         var _loc1_:Number = 0;
         if(flags[kFLAGS.PLAYER_COMPANION_0] != "")
         {
            _loc1_ += 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] != "")
         {
            _loc1_ += 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] != "")
         {
            _loc1_ += 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] != "")
         {
            _loc1_ += 1;
         }
         return _loc1_;
      }
      
      public function canFlyNoWings() : Boolean
      {
         return this.canFlyOnFlyingSwords() || hasPerk(PerkLib.GclassHeavenTribulationSurvivor) || tailType == Tail.KITSHOO && tailCount >= 9 || this.jetpackChecks();
      }
      
      public function canFlyOnFlyingSwords() : Boolean
      {
         return (this.weaponFlyingSwordsPerk == "Large" || this.weaponFlyingSwordsPerk == "Massive") && this.usingSingleFlyingSword();
      }
      
      public function usingSingleFlyingSword() : Boolean
      {
         return this.weaponFlyingSwords.count == 1;
      }
      
      public function jetpackChecks() : Boolean
      {
         return hasKeyItem("Jetpack") >= 0 || hasKeyItem("MK2 Jetpack") >= 0;
      }
      
      public function gaindHoldWithBothHandBonus() : Boolean
      {
         return hasPerk(PerkLib.HoldWithBothHands) && !this.isFistOrFistWeapon() && this.isNotHavingShieldCuzPerksNotWorkingOtherwise() && ((this.weapon.isSingleLarge() || this.weaponOff.isSingleLarge()) && !hasPerk(PerkLib.GigantGrip) || (this.weapon.isSingleMassive() || this.weaponOff.isSingleMassive()) && (!hasPerk(PerkLib.TitanGrip) || hasFourArms() && !hasPerk(PerkLib.GigantGripSu)));
      }
      
      public function gaindHoldWithAllHandBonus() : Boolean
      {
         return hasPerk(PerkLib.FocusingGrip) && !this.isFistOrFistWeapon() && this.isNotHavingShieldCuzPerksNotWorkingOtherwise() && ((this.weapon.isSingleMedium() || this.weapon.isSingleLarge() || this.weapon.isSingleMassive()) && this.weaponOff.isNothing || (this.weaponOff.isSingleMedium() || this.weaponOff.isSingleLarge() || this.weaponOff.isSingleMassive()) && this.weapon.isNothing);
      }
      
      public function checkVitalStrike() : Boolean
      {
         return hasPerk(PerkLib.VitalStrike) && this.gaindHoldWithAllHandBonus();
      }
      
      public function checkTempestTrance() : Boolean
      {
         return hasPerk(PerkLib.TempestTrance) && hasStatusEffect(StatusEffects.YataganVortex);
      }
      
      public function isMeetingNaturalJousterReq() : Boolean
      {
         return (isTaur() || isDrider() || canFly()) && spe >= 60 && hasPerk(PerkLib.Naturaljouster) || spe >= 150 && hasPerk(PerkLib.Naturaljouster);
      }
      
      public function isMeetingNaturalJousterMasterGradeReq() : Boolean
      {
         return (isTaur() || isDrider() || canFly()) && spe >= 180 && hasPerk(PerkLib.NaturaljousterMastergrade) || spe >= 450 && hasPerk(PerkLib.NaturaljousterMastergrade);
      }
      
      public function haveWeaponForJouster() : Boolean
      {
         return this.isSpearTypeWeapon() || this.isPolearmTypeWeapon() || this.isStaffTypeWeapon() && hasPerk(PerkLib.Shillelagh);
      }
      
      public function playerIsBlinded() : Boolean
      {
         return (hasStatusEffect(StatusEffects.Blind) || hasStatusEffect(StatusEffects.Snowstorms)) && !hasPerk(PerkLib.SixthSense);
      }
      
      public function flameBladeActiveMain() : Boolean
      {
         return (this.weapon.isDuelingType() || this.weapon.isSwordType() || this.weapon.isAxeType() || this.weapon.isDaggerType() || this.weapon.isScytheType()) && hasStatusEffect(StatusEffects.FlameBlade);
      }
      
      public function flameBladeActiveOff() : Boolean
      {
         return (this.weaponOff.isDuelingType() || this.weaponOff.isSwordType() || this.weaponOff.isAxeType() || this.weaponOff.isDaggerType() || this.weaponOff.isScytheType()) && hasStatusEffect(StatusEffects.FlameBlade);
      }
      
      public function electrifyWeaponActiveMain() : Boolean
      {
         return (this.weapon.isDuelingType() || this.weapon.isSwordType() || this.weapon.isSpearType() || this.weapon.isStaffType()) && hasStatusEffect(StatusEffects.ElectrifyWeapon);
      }
      
      public function electrifyWeaponActiveOff() : Boolean
      {
         return (this.weaponOff.isDuelingType() || this.weaponOff.isSwordType() || this.weaponOff.isSpearType() || this.weaponOff.isStaffType()) && hasStatusEffect(StatusEffects.ElectrifyWeapon);
      }
      
      public function winterRiderActiveMain() : Boolean
      {
         return hasStatusEffect(StatusEffects.WinterRider);
      }
      
      public function winterRiderActiveOff() : Boolean
      {
         return hasStatusEffect(StatusEffects.WinterRider);
      }
      
      public function nitrobladeActiveMain() : Boolean
      {
         return (this.weapon.isDuelingType() || this.weapon.isSwordType() || this.weapon.isAxeType() || this.weapon.isDaggerType() || this.weapon.isScytheType() || this.weapon.isMaceHammerType()) && hasStatusEffect(StatusEffects.Nitroblade);
      }
      
      public function nitrobladeActiveOff() : Boolean
      {
         return (this.weaponOff.isDuelingType() || this.weaponOff.isSwordType() || this.weaponOff.isAxeType() || this.weaponOff.isDaggerType() || this.weaponOff.isScytheType() || this.weaponOff.isMaceHammerType()) && hasStatusEffect(StatusEffects.Nitroblade);
      }
      
      public function mummyControlLimit() : Number
      {
         var _loc1_:Number = 5;
         if(perkv1(IMutationsLib.AlphaHowlIM) >= 1)
         {
            _loc1_ += perkv1(IMutationsLib.AlphaHowlIM) * 5;
         }
         return _loc1_;
      }
      
      public function zombieControlLimit() : Number
      {
         var _loc1_:Number = 5;
         if(hasStatusEffect(StatusEffects.PhylacteryEnchantment1))
         {
            _loc1_ *= 2;
         }
         return _loc1_;
      }
      
      public function matangoControlLimit() : Number
      {
         var _loc1_:Number = 0;
         if(hasPerk(PerkLib.AbsorbNutrient) && perkv1(PerkLib.AbsorbNutrient) > 2)
         {
            if(perkv1(PerkLib.AbsorbNutrient) > 6)
            {
               _loc1_ += 5;
            }
            _loc1_ += 5 * (perkv1(PerkLib.AbsorbNutrient) - 2);
         }
         return _loc1_;
      }
      
      public function zerkSereneMind() : Boolean
      {
         return hasPerk(PerkLib.SereneMind) && (hasStatusEffect(StatusEffects.Berzerking) || hasStatusEffect(StatusEffects.Lustzerking));
      }
      
      public function immuneToBleed() : Boolean
      {
         return perkv1(IMutationsLib.SlimeFluidIM) >= 1;
      }
      
      public function immuneToBurn() : Boolean
      {
         return hasAnyPerk(PerkLib.FireAffinity,PerkLib.FireShadowAffinity,PerkLib.AffinityIgnis);
      }
      
      public function immuneToAcid() : Boolean
      {
         return hasAnyPerk(PerkLib.AcidAffinity);
      }
      
      public function immuneToFrostBurn() : Boolean
      {
         return hasAnyPerk(PerkLib.ColdAffinity,PerkLib.ColdMastery,PerkLib.AffinityUndine);
      }
      
      public function progressBloodDemon() : Number
      {
         var _loc1_:Number = 2;
         if(hasPerk(PerkLib.BloodDemonToughness))
         {
            _loc1_ += 1;
         }
         if(hasPerk(PerkLib.MyBloodForBloodPuppies))
         {
            _loc1_ += 1;
         }
         if(hasPerk(PerkLib.YourPainMyPower))
         {
            _loc1_ += 1;
         }
         if(hasPerk(PerkLib.BloodDemonIntelligence))
         {
            _loc1_ += 1;
         }
         return _loc1_;
      }
      
      public function compatibileSwordImmortalWeaponsMain() : Boolean
      {
         if(this.weapon.isSwordType() || this.weapon.isDuelingType() || this.weapon.isDaggerType())
         {
            return true;
         }
         return false;
      }
      
      public function compatibileSwordImmortalWeaponsOff() : Boolean
      {
         if(this.weaponOff.isSwordType() || this.weaponOff.isDuelingType() || this.weaponOff.isDaggerType())
         {
            return true;
         }
         return false;
      }
      
      public function pcHaveBleedAbility() : Boolean
      {
         return this.isRaceCached(Races.KAMAITACHI) && arms.type == Arms.KAMAITACHI || this.isRaceCached(Races.HELLCAT) || (this.isRaceCached(Races.YUKIONNA) && hasPerk(PerkLib.ColdAffinity) || perkv1(IMutationsLib.FrozenHeartIM) >= 1) || hasPerk(PerkLib.DragonRegalBreath) || tailType == Tail.GARGOYLE_2 || faceType == Face.WOLF || Face.Types[faceType].bite || this.isRaceCached(Races.COUATL) || this.hasAGoreAttack();
      }
      
      public function werebeastRacesPerkHousekeeping(param1:Number) : void
      {
         if(param1 != 1 && hasPerk(PerkLib.Lycanthropy))
         {
            createPerk(PerkLib.LycanthropyDormant,0,0,0,0);
            removePerk(PerkLib.Lycanthropy);
         }
         if(param1 != 2 && hasPerk(PerkLib.Vulpesthropy))
         {
            createPerk(PerkLib.VulpesthropyDormant,0,0,0,0);
            removePerk(PerkLib.Vulpesthropy);
         }
         if(param1 != 3 && hasPerk(PerkLib.Selachimorphanthropy))
         {
            createPerk(PerkLib.SelachimorphanthropyDormant,0,0,0,0);
            removePerk(PerkLib.Selachimorphanthropy);
         }
         if(param1 != 4 && hasPerk(PerkLib.Araneathropy))
         {
            createPerk(PerkLib.AraneathropyDormant,0,0,0,0);
            removePerk(PerkLib.Araneathropy);
         }
      }
      
      public function allEquipment() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         for each(_loc2_ in ItemConstants.EquipmentSlotIds)
         {
            if(Boolean(this._equipment[_loc2_]) && !this._equipment[_loc2_].isNothing)
            {
               _loc1_.push(this._equipment[_loc2_]);
            }
         }
         return _loc1_;
      }
      
      public function replaceEquipment(param1:Equipable, param2:Equipable) : Boolean
      {
         var _loc3_:int = this.slotOfEquippedItem(param1);
         if(_loc3_ !== -1)
         {
            this.internalEquipItem(_loc3_,param2 as Equipable,false,true);
         }
         return false;
      }
      
      public function hasItemEffect(param1:ItemEffectType) : Boolean
      {
         var _loc2_:ItemType = null;
         for each(_loc2_ in this.allEquipment())
         {
            if(_loc2_.hasEffect(param1))
            {
               return true;
            }
         }
         return false;
      }
      
      public function itemEffectPower(param1:ItemEffectType, param2:String = "sum") : Number
      {
         var _loc4_:ItemType = null;
         var _loc5_:Number = NaN;
         var _loc3_:Number = 0;
         for each(_loc4_ in this.allEquipment())
         {
            _loc5_ = _loc4_.effectPower(param1);
            switch(param2)
            {
               case "sum":
                  _loc3_ += _loc5_;
                  break;
               case "max":
                  _loc3_ = Math.max(_loc3_,_loc5_);
                  break;
               case "min":
                  _loc3_ = Math.min(_loc3_,_loc5_);
            }
         }
         return _loc3_;
      }
      
      public function findItemEffect(param1:ItemEffectType) : ItemEffect
      {
         var _loc2_:ItemType = null;
         var _loc3_:ItemEffect = null;
         for each(_loc2_ in this.allEquipment())
         {
            _loc3_ = _loc2_.findEffect(param1);
            if(_loc3_)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function findItemEffectAndItem(param1:ItemEffectType) : Array
      {
         var _loc2_:ItemType = null;
         var _loc3_:ItemEffect = null;
         for each(_loc2_ in this.allEquipment())
         {
            _loc3_ = _loc2_.findEffect(param1);
            if(_loc3_)
            {
               return [_loc3_,_loc2_];
            }
         }
         return null;
      }
      
      public function allItemEffects(param1:ItemEffectType) : Array
      {
         var _loc3_:ItemType = null;
         var _loc4_:ItemEffect = null;
         var _loc2_:Array = [];
         for each(_loc3_ in this.allEquipment())
         {
            _loc4_ = _loc3_.findEffect(param1);
            if(_loc4_)
            {
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      public function equippedKnownCursedItems() : Array
      {
         var _loc2_:int = 0;
         var _loc3_:Equipable = null;
         var _loc1_:Array = [];
         for each(_loc2_ in ItemConstants.EquipmentSlotIds)
         {
            _loc3_ = this._equipment[_loc2_];
            if(Boolean(_loc3_) && Boolean(_loc3_ is IDynamicItem) && (_loc3_ as IDynamicItem).curseStatus == ItemConstants.CS_KNOWN_CURSED)
            {
               _loc1_.push(_loc3_);
            }
         }
         return _loc1_;
      }
      
      public function carriedKnownCursedItems() : Array
      {
         var _loc2_:ItemSlotClass = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this.itemSlots)
         {
            if(_loc2_.unlocked && _loc2_.itype is IDynamicItem && (_loc2_.itype as IDynamicItem).curseStatus == ItemConstants.CS_KNOWN_CURSED)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function carryUniqueCursedItems() : Boolean
      {
         return this.weaponRange == game.weaponsrange.SAGITTB || this.necklace == game.necklaces.SILCNEC;
      }
      
      override public function get weaponName() : String
      {
         return this.weapon.name;
      }
      
      override public function get weaponVerb() : String
      {
         return this.weapon.verb;
      }
      
      override public function get weaponAttack() : Number
      {
         return this.calcWeaponAttack(this.weapon,false);
      }
      
      public function get weaponBaseAttack() : Number
      {
         return this.weapon.attack;
      }
      
      override public function get weaponType() : String
      {
         return this.weapon.type || "";
      }
      
      override public function get weaponValue() : Number
      {
         return this.weapon.value;
      }
      
      override public function get weaponOffhandName() : String
      {
         return this.weaponOff.name;
      }
      
      override public function get weaponOffhandVerb() : String
      {
         return this.weaponOff.verb;
      }
      
      override public function get weaponOffhandAttack() : Number
      {
         return this.calcWeaponAttack(this.weapon,true);
      }
      
      public function get weaponOffhandBaseAttack() : Number
      {
         return this.weaponOff.attack;
      }
      
      override public function get weaponOffhandType() : String
      {
         return this.weaponOff.type || "";
      }
      
      override public function get weaponOffhandValue() : Number
      {
         return this.weaponOff.value;
      }
      
      public function calcWeaponAttack(param1:Weapon, param2:Boolean) : Number
      {
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc3_:int = this.newGamePlusMod() + 1;
         var _loc4_:Number = 0;
         if(param2)
         {
            _loc4_ += this.weaponOff.attack;
         }
         else
         {
            _loc4_ += param1.attack;
         }
         if(param1.type == ItemConstants.WT_STAFF && hasPerk(PerkLib.Shillelagh))
         {
            _loc4_ += 30;
         }
         var _loc5_:Number = 0;
         if(hasPerk(PerkLib.WeaponMastery) && str >= 100)
         {
            if(param1.isSingleLarge() || this.weaponOff.isSingleLarge() || this.hasAetherTwinsTier2())
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.WeaponGrandMastery) && (param1.isLarge() || param1.isDualLarge() || this.weaponOff.isLarge() || this.weaponOff.isDualLarge() || this.hasAetherTwinsTier2()) && str >= 140)
            {
               _loc5_ += 0.5;
            }
            if(hasPerk(PerkLib.GigantGripEx) && hasPerk(PerkLib.MassiveSynergyEx) && (param1.isMassive() || param1.isDualMassive() || this.weaponOff.isMassive() || this.weaponOff.isDualMassive()))
            {
               _loc5_ *= 2;
            }
            _loc5_ += 1;
            if(param2 && (this.weaponOff.isSingleLarge() || this.weaponOff.isLarge() || this.weaponOff.isDualLarge() || hasPerk(PerkLib.GigantGripEx) && (this.weaponOff.isMassive() || this.weaponOff.isDualMassive())))
            {
               _loc4_ *= _loc5_;
            }
            else if(hasPerk(PerkLib.GigantGripEx) && (param1.isMassive() || param1.isDualMassive()))
            {
               _loc4_ *= _loc5_;
            }
            else
            {
               _loc4_ *= _loc5_;
            }
         }
         if(hasPerk(PerkLib.HiddenMomentum) && (param1.isSingleLarge() || this.weaponOff.isSingleLarge() || this.hasAetherTwinsTier2() || hasPerk(PerkLib.GigantGripEx) && param1.isSingleMassive() || hasPerk(PerkLib.GigantGripEx) && this.weaponOff.isSingleMassive()) && str >= 75 && spe >= 50)
         {
            if(hasPerk(PerkLib.MassiveSynergyEx) && hasPerk(PerkLib.GigantGripEx) && (param1.isSingleMassive() || this.weaponOff.isSingleMassive()))
            {
               if(param2 && (this.weaponOff.isSingleLarge() || hasPerk(PerkLib.GigantGripEx) && this.weaponOff.isSingleMassive()))
               {
                  _loc4_ += (str + spe - 100) * 0.5;
               }
               else
               {
                  _loc4_ += (str + spe - 100) * 0.4;
               }
            }
            else if(param2 && (this.weaponOff.isSingleLarge() || hasPerk(PerkLib.GigantGripEx) && this.weaponOff.isSingleMassive()))
            {
               _loc4_ += (str + spe - 100) * 0.2;
            }
            else
            {
               _loc4_ += (str + spe - 100) * 0.2;
            }
         }
         if(hasPerk(PerkLib.HiddenDualMomentum) && (param1.isDualLarge() || this.weaponOff.isDualLarge() || this.hasAetherTwinsTier2()) && str >= 150 && spe >= 100)
         {
            if(param2 && this.weaponOff.isMassive())
            {
               _loc4_ += (str + spe - 200) * 0.2;
            }
            else
            {
               _loc4_ += (str + spe - 200) * 0.2;
            }
         }
         if(hasPerk(PerkLib.HiddenDualMomentum) && hasPerk(PerkLib.GigantGripEx) && (param1.isDualMassive() || this.weaponOff.isDualMassive()) && str >= 150 && spe >= 100)
         {
            if(hasPerk(PerkLib.MassiveSynergyEx))
            {
               if(param2 && this.weaponOff.isDualMassive())
               {
                  _loc4_ += (str + spe - 200) * 0.5;
               }
               else
               {
                  _loc4_ += (str + spe - 200) * 0.4;
               }
            }
            else if(param2 && this.weaponOff.isDualMassive())
            {
               _loc4_ += (str + spe - 200) * 0.2;
            }
            else
            {
               _loc4_ += (str + spe - 200) * 0.2;
            }
         }
         if(hasPerk(PerkLib.LightningStrikes) && spe >= 60 && ((param1.isMedium() || this.weaponOff.isMedium()) && !this.isFistOrFistWeapon()))
         {
            if(param2 && this.weaponOff.isMedium())
            {
               _loc4_ += (spe - 50) * 0.3;
            }
            else
            {
               _loc4_ += (spe - 50) * 0.3;
            }
         }
         if(param1.isHybrid() && this.shieldName == "nothing")
         {
            _loc4_ *= 1.5;
         }
         if(hasPerk(PerkLib.StarlightStrikes) && spe >= 60 && (param1.isSingleSmall() || param1.isDualSmall() || this.weaponOff.isSingleSmall() || this.weaponOff.isDualSmall()))
         {
            if(param2 && (this.weaponOff.isSingleSmall() || this.weaponOff.isDualSmall()))
            {
               _loc4_ += (spe - 50) * 0.2;
            }
            else
            {
               _loc4_ += (spe - 50) * 0.2;
            }
         }
         if(hasPerk(PerkLib.SteelImpact))
         {
            _loc4_ += tou * 0.5;
         }
         if(hasPerk(PerkLib.MightyWeapon) && (this.isWrathWeaponMain() || this.isDualWrathWeaponMain() || this.isWrathWeaponOff() || this.isDualWrathWeaponOff()))
         {
            if(param2 && (this.isWrathWeaponOff() || this.isDualWrathWeaponOff()))
            {
               if(this.weaponOff.isMassive())
               {
                  _loc4_ += 12;
               }
               else if(this.weaponOff.isLarge())
               {
                  _loc4_ += 9;
               }
               else if(this.weaponOff.isMedium())
               {
                  _loc4_ += 6;
               }
               else
               {
                  _loc4_ += 3;
               }
            }
            else if(param1.isMassive())
            {
               _loc4_ += 12;
            }
            else if(param1.isLarge())
            {
               _loc4_ += 9;
            }
            else if(param1.isMedium())
            {
               _loc4_ += 6;
            }
            else
            {
               _loc4_ += 3;
            }
         }
         if(hasPerk(PerkLib.Chivalry) && (param1.isSwordType() || this.weaponOff.isSwordType()))
         {
            if(param2 && this.weaponOff.isSwordType())
            {
               _loc4_ += 10;
            }
            else
            {
               _loc4_ += 10;
            }
         }
         if(this.isFistOrFistWeapon())
         {
            if(hasPerk(PerkLib.IronFistsI) && str >= 50)
            {
               _loc4_ += 10;
            }
            if(hasPerk(PerkLib.IronFistsII) && str >= 65)
            {
               _loc4_ += 10;
            }
            if(hasPerk(PerkLib.IronFistsIII) && str >= 80)
            {
               _loc4_ += 10;
            }
            if(hasPerk(PerkLib.IronFistsIV) && str >= 95)
            {
               _loc4_ += 10;
            }
            if(hasPerk(PerkLib.IronFistsV) && str >= 110)
            {
               _loc4_ += 10;
            }
            if(hasPerk(PerkLib.IronFistsVI) && str >= 125)
            {
               _loc4_ += 10;
            }
            if(hasPerk(PerkLib.JobBrawler) && str >= 60)
            {
               _loc4_ += 5 * _loc3_;
            }
            if(hasPerk(PerkLib.MightyFist) && this.isFistOrFistWeapon())
            {
               _loc4_ += 5 * _loc3_;
            }
            if(SceneLib.combat.unarmedAttack())
            {
               _loc4_ += SceneLib.combat.unarmedAttack();
            }
         }
         if(hasPerk(PerkLib.PrestigeJobTempest) && (param1.isDualWielded() || param1 == game.weapons.DAISHO))
         {
            _loc4_ += 5 * _loc3_;
         }
         if(perkv1(IMutationsLib.LivingWeaponIM) >= 1)
         {
            _loc4_ += Math.round(this.armorDef * 0.25 * perkv1(IMutationsLib.LivingWeaponIM));
         }
         if(perkv1(IMutationsLib.MantislikeAgilityIM) >= 4)
         {
            _loc4_ += speStat.core.value;
            _loc4_ += speStat.train.value;
         }
         if(hasStatusEffect(StatusEffects.KonstantinWeaponSharpening) && this.weaponName != "fists")
         {
            _loc4_ *= 1 + statusEffectv2(StatusEffects.KonstantinWeaponSharpening) / 100;
         }
         if(hasStatusEffect(StatusEffects.Berzerking) || hasStatusEffect(StatusEffects.Lustzerking))
         {
            _loc6_ = 0;
            _loc7_ = 1;
            if(hasStatusEffect(StatusEffects.Berzerking))
            {
               _loc6_ += 15 + 15 * _loc3_;
               if(hasPerk(PerkLib.ColdFury))
               {
                  _loc6_ += 5 + 5 * _loc3_;
               }
               if(hasPerk(PerkLib.ColderFury))
               {
                  _loc6_ += 10 + 10 * _loc3_;
               }
               if(hasPerk(PerkLib.PrestigeJobBerserker) && statusEffectv2(StatusEffects.Berzerking) >= 1)
               {
                  _loc7_ += statusEffectv2(StatusEffects.Berzerking);
               }
            }
            if(hasStatusEffect(StatusEffects.Lustzerking))
            {
               _loc6_ += 15 + 15 * _loc3_;
               if(hasPerk(PerkLib.ColdLust))
               {
                  _loc6_ += 5 + 5 * _loc3_;
               }
               if(hasPerk(PerkLib.ColderLust))
               {
                  _loc6_ += 10 + 10 * _loc3_;
               }
               if(hasPerk(PerkLib.PrestigeJobBerserker) && statusEffectv2(StatusEffects.Lustzerking) >= 1)
               {
                  _loc7_ += statusEffectv2(StatusEffects.Lustzerking);
               }
            }
            _loc6_ *= _loc7_;
            if(perkv1(IMutationsLib.SalamanderAdrenalGlandsIM) >= 3)
            {
               _loc6_ += 30 + 30 * _loc3_;
            }
            if(perkv1(IMutationsLib.SalamanderAdrenalGlandsIM) >= 4)
            {
               _loc6_ += 30 + 30 * _loc3_;
            }
            if(hasPerk(PerkLib.Lustzerker) && (this.jewelryName == "Flame Lizard ring" || this.jewelryName2 == "Flame Lizard ring" || this.jewelryName3 == "Flame Lizard ring" || this.jewelryName4 == "Flame Lizard ring"))
            {
               _loc6_ += 5 + 5 * _loc3_;
            }
            if(hasPerk(PerkLib.BerserkerArmor))
            {
               _loc6_ += 5 + 5 * _loc3_;
            }
            if(hasStatusEffect(StatusEffects.Berzerking) && hasStatusEffect(StatusEffects.Lustzerking))
            {
               _loc8_ = 1.5;
               if(hasPerk(PerkLib.ColderFury))
               {
                  _loc6_ += 0.5;
               }
               if(hasPerk(PerkLib.ColderLust))
               {
                  _loc6_ += 0.5;
               }
               if(hasPerk(PerkLib.ColdFury))
               {
                  _loc6_ += 0.25;
               }
               if(hasPerk(PerkLib.ColdLust))
               {
                  _loc6_ += 0.25;
               }
               _loc6_ *= _loc8_;
            }
            _loc4_ += _loc6_;
         }
         if(hasStatusEffect(StatusEffects.TechOverdrive) && (this.isTechWeapons() || this.isInGoblinMech() || this.isInNonGoblinMech()))
         {
            _loc4_ += 20 + 20 * _loc3_;
         }
         if(isGargoyle() && Forgefather.material == "ebony")
         {
            if(Forgefather.refinement == 0)
            {
               _loc4_ *= 1.15;
            }
            if(Forgefather.refinement == 1)
            {
               _loc4_ *= 1.25;
            }
            if(Forgefather.refinement == 2 || Forgefather.refinement == 3)
            {
               _loc4_ *= 1.5;
            }
            if(Forgefather.refinement >= 4)
            {
               _loc4_ *= 2;
            }
         }
         if(hasStatusEffect(StatusEffects.ChargeWeapon))
         {
            if(this.weaponName == "fists" && !hasPerk(PerkLib.ImprovingNaturesBlueprintsNaturalWeapons))
            {
               _loc4_ += 0;
            }
            else if(param2)
            {
               _loc4_ += Math.round(statusEffectv1(StatusEffects.ChargeWeapon)) * (this.meleeOffWeaponSize() + 1);
            }
            else
            {
               _loc4_ += Math.round(statusEffectv1(StatusEffects.ChargeWeapon)) * (this.meleeMainWeaponSize() + 1);
            }
         }
         if(hasStatusEffect(StatusEffects.AttackPotion))
         {
            if(this.weaponName == "fists" && !hasPerk(PerkLib.ImprovingNaturesBlueprintsNaturalWeapons))
            {
               _loc4_ += 0;
            }
            else
            {
               _loc4_ += Math.round(statusEffectv1(StatusEffects.AttackPotion));
            }
         }
         if(statStore.hasBuff("CrinosShape") && hasPerk(PerkLib.BestialBlademaster))
         {
            _loc9_ = 0.1;
            if(hasStatusEffect(StatusEffects.Berzerking))
            {
               if(hasPerk(PerkLib.PrestigeJobBerserker) && statusEffectv2(StatusEffects.Berzerking) >= 1)
               {
                  _loc9_ += 0.1 * statusEffectv2(StatusEffects.Berzerking);
               }
               _loc9_ += 0.1;
            }
            if(hasStatusEffect(StatusEffects.Lustzerking))
            {
               if(hasPerk(PerkLib.PrestigeJobBerserker) && statusEffectv2(StatusEffects.Lustzerking) >= 1)
               {
                  _loc9_ += 0.1 * statusEffectv2(StatusEffects.Lustzerking);
               }
               _loc9_ += 0.1;
            }
            if(perkv1(IMutationsLib.FerasBirthrightIM) >= 2)
            {
               _loc9_ *= 2;
            }
            _loc4_ *= 1 + _loc9_;
         }
         return Math.round(_loc4_);
      }
      
      public function isDualWieldMelee() : Boolean
      {
         return this.weapon.isDual();
      }
      
      public function isDualWieldRanged() : Boolean
      {
         return this.weaponRangePerk == ItemConstants.WT_DUAL_FIREARMS || this.weaponRangePerk == ItemConstants.WT_DUAL_2H_FIREARMS;
      }
      
      public function isDualWield() : Boolean
      {
         return this.weapon.isDualWielded() || this.isDualWieldRanged();
      }
      
      public function isArtifactBow() : Boolean
      {
         return this.weaponRange == game.weaponsrange.BOWGUID || this.weaponRange == game.weaponsrange.BOWHODR;
      }
      
      public function isBowTypeWeapon() : Boolean
      {
         return this.weaponRangePerk == ItemConstants.WT_BOW;
      }
      
      public function isCrossbowTypeWeapon() : Boolean
      {
         return this.weaponRangePerk == ItemConstants.WT_CROSSBOW;
      }
      
      public function isThrownTypeWeapon() : Boolean
      {
         return this.weaponRangePerk == ItemConstants.WT_THROWING;
      }
      
      public function isFirearmTypeWeapon() : Boolean
      {
         return this.weaponRangePerk == ItemConstants.WT_PISTOL || this.weaponRangePerk == ItemConstants.WT_RIFLE || this.weaponRangePerk == ItemConstants.WT_2H_FIREARM || this.isDualWieldRanged();
      }
      
      public function isUsingTome() : Boolean
      {
         return this.weaponRangeName == "nothing" || this.weaponRangeName == "Inquisitor’s Tome" || this.weaponRangeName == "Sage’s Sketchbook";
      }
      
      public function isUsingSpear() : Boolean
      {
         return this.weapon.isSpearType();
      }
      
      public function isUsingStaff() : Boolean
      {
         return this.weapon.isStaffType() || this.weaponOff.isStaffType();
      }
      
      public function isUsingWand() : Boolean
      {
         return this.weapon.isWandType();
      }
      
      public function isEnergyMeleeWeapon() : Boolean
      {
         return this.weapon == game.weapons.TIDAR || this.weapon == game.weapons.ENESWOR || this.weapon == game.weapons.TENESWOR || this.weapon == game.weapons.ENESPEA || this.weapon == game.weapons.TENESPEA;
      }
      
      public function isEnergyRangeWeapon() : Boolean
      {
         return this.weaponRange == game.weaponsrange.ENERGYG || this.weaponRange == game.weaponsrange.TENERGYG;
      }
      
      public function meleeMainWeaponSize() : Number
      {
         var _loc1_:Number = NaN;
         if(this.weapon.isSmall() || this.isFistOrFistWeapon() && !this.isLargeGauntletWeapon() || this.hasAetherTwinsTierS1() || this.hasAetherTwinsTierS2())
         {
            _loc1_ = 0;
         }
         if(this.weapon.isMedium() || this.hasAetherTwinsTierMedium1() || this.hasAetherTwinsTierMedium2())
         {
            _loc1_ = 1;
         }
         if(this.weapon.isLarge() || this.isLargeGauntletWeapon() || this.hasAetherTwinsTierLarge1() || this.hasAetherTwinsTierLarge2())
         {
            _loc1_ = 2;
         }
         if(this.weapon.isMassive())
         {
            _loc1_ = 3;
         }
         return _loc1_;
      }
      
      public function meleeOffWeaponSize() : Number
      {
         var _loc1_:Number = NaN;
         if(this.weaponOff.isSmall())
         {
            _loc1_ = 0;
         }
         if(this.weaponOff.isMedium())
         {
            _loc1_ = 1;
         }
         if(this.weaponOff.isLarge())
         {
            _loc1_ = 2;
         }
         if(this.weaponOff.isMassive())
         {
            _loc1_ = 3;
         }
         return _loc1_;
      }
      
      override public function get weaponRangeName() : String
      {
         return this.weaponRange.name;
      }
      
      override public function get weaponRangeVerb() : String
      {
         return this.weaponRange.verb;
      }
      
      override public function get weaponRangeAttack() : Number
      {
         var _loc1_:int = this.newGamePlusMod() + 1;
         var _loc2_:Number = this.weaponRange.attack;
         if(hasPerk(PerkLib.PracticedShot) && str >= 60 && (this.weaponRangePerk == "Bow" || this.weaponRangePerk == "Crossbow" || this.weaponRangePerk == "Throwing"))
         {
            if(hasPerk(PerkLib.EagleEye))
            {
               _loc2_ *= 2;
            }
            else
            {
               _loc2_ *= 1.5;
            }
         }
         if(hasPerk(PerkLib.Sharpshooter) && this.weaponRangePerk != "Bow")
         {
            if(inte < 201)
            {
               _loc2_ *= 1 + inte / 200;
            }
            else
            {
               _loc2_ *= 2;
            }
         }
         if(isGargoyle() && Forgefather.material == "sandstone")
         {
            if(Forgefather.refinement == 0)
            {
               _loc2_ *= 1.15;
            }
            if(Forgefather.refinement == 1)
            {
               _loc2_ *= 1.25;
            }
            if(Forgefather.refinement == 2 || Forgefather.refinement == 3)
            {
               _loc2_ *= 1.5;
            }
            if(Forgefather.refinement >= 4)
            {
               _loc2_ *= 2;
            }
         }
         if(hasStatusEffect(StatusEffects.TechOverdrive) && (this.isFirearmTypeWeapon() || this.isInGoblinMech() || this.isInNonGoblinMech()))
         {
            _loc2_ += 20 + 20 * _loc1_;
         }
         if(hasStatusEffect(StatusEffects.ChargeRWeapon) && !this.isUsingTome())
         {
            _loc2_ += Math.round(statusEffectv1(StatusEffects.ChargeRWeapon));
         }
         return Math.round(_loc2_);
      }
      
      public function get weaponRangeBaseAttack() : Number
      {
         return this.weaponRange.attack;
      }
      
      override public function get weaponRangePerk() : String
      {
         return this.weaponRange.perk || "";
      }
      
      override public function get weaponRangeValue() : Number
      {
         return this.weaponRange.value;
      }
      
      public function get ammo() : int
      {
         return flags[kFLAGS.FLINTLOCK_PISTOL_AMMO];
      }
      
      public function set ammo(param1:int) : void
      {
         flags[kFLAGS.FLINTLOCK_PISTOL_AMMO] = param1;
      }
      
      override public function get weaponFlyingSwordsName() : String
      {
         return this.weaponFlyingSwords.name;
      }
      
      override public function get weaponFlyingSwordsVerb() : String
      {
         return this.weaponFlyingSwords.verb;
      }
      
      override public function get weaponFlyingSwordsAttack() : Number
      {
         return this.weaponFlyingSwords.attack;
      }
      
      public function get weaponFlyingSwordsCount() : Number
      {
         return this.weaponFlyingSwords.count;
      }
      
      public function get weaponFlyingSwordsBaseAttack() : Number
      {
         return this.weaponFlyingSwords.attack;
      }
      
      override public function get weaponFlyingSwordsPerk() : String
      {
         return this.weaponFlyingSwords.perk || "";
      }
      
      override public function get weaponFlyingSwordsValue() : Number
      {
         return this.weaponFlyingSwords.value;
      }
      
      override public function get miscjewelryName() : String
      {
         return this.miscJewelry1.name;
      }
      
      override public function get miscjewelryEffectId() : Number
      {
         return this.miscJewelry1.effectId;
      }
      
      override public function get miscjewelryEffectMagnitude() : Number
      {
         return this.miscJewelry1.effectMagnitude;
      }
      
      override public function get miscjewelryPerk() : String
      {
         return this.miscJewelry1.perk;
      }
      
      override public function get miscjewelryValue() : Number
      {
         return this.miscJewelry1.value;
      }
      
      override public function get miscjewelryName2() : String
      {
         return this.miscJewelry2.name;
      }
      
      override public function get miscjewelryEffectId2() : Number
      {
         return this.miscJewelry2.effectId;
      }
      
      override public function get miscjewelryEffectMagnitude2() : Number
      {
         return this.miscJewelry2.effectMagnitude;
      }
      
      override public function get miscjewelryPerk2() : String
      {
         return this.miscJewelry2.perk;
      }
      
      override public function get miscjewelryValue2() : Number
      {
         return this.miscJewelry2.value;
      }
      
      override public function get headjewelryName() : String
      {
         return this.headJewelry.name;
      }
      
      override public function get headjewelryEffectId() : Number
      {
         return this.headJewelry.effectId;
      }
      
      override public function get headjewelryEffectMagnitude() : Number
      {
         return this.headJewelry.effectMagnitude;
      }
      
      override public function get headjewelryPerk() : String
      {
         return this.headJewelry.perk;
      }
      
      override public function get headjewelryValue() : Number
      {
         return this.headJewelry.value;
      }
      
      override public function get necklaceName() : String
      {
         return this.necklace.name;
      }
      
      override public function get necklaceEffectId() : Number
      {
         return this.necklace.effectId;
      }
      
      override public function get necklaceEffectMagnitude() : Number
      {
         return this.necklace.effectMagnitude;
      }
      
      override public function get necklacePerk() : String
      {
         return this.necklace.perk;
      }
      
      override public function get necklaceValue() : Number
      {
         return this.necklace.value;
      }
      
      override public function get jewelryName() : String
      {
         return this.jewelry1.name;
      }
      
      override public function get jewelryEffectId() : Number
      {
         return this.jewelry1.effectId;
      }
      
      override public function get jewelryEffectMagnitude() : Number
      {
         return this.jewelry1.effectMagnitude;
      }
      
      override public function get jewelryPerk() : String
      {
         return this.jewelry1.perk;
      }
      
      override public function get jewelryValue() : Number
      {
         return this.jewelry1.value;
      }
      
      override public function get jewelryName2() : String
      {
         return this.jewelry2.name;
      }
      
      override public function get jewelryEffectId2() : Number
      {
         return this.jewelry2.effectId;
      }
      
      override public function get jewelryEffectMagnitude2() : Number
      {
         return this.jewelry2.effectMagnitude;
      }
      
      override public function get jewelryPerk2() : String
      {
         return this.jewelry2.perk;
      }
      
      override public function get jewelryValue2() : Number
      {
         return this.jewelry2.value;
      }
      
      override public function get jewelryName3() : String
      {
         return this.jewelry3.name;
      }
      
      override public function get jewelryEffectId3() : Number
      {
         return this.jewelry3.effectId;
      }
      
      override public function get jewelryEffectMagnitude3() : Number
      {
         return this.jewelry3.effectMagnitude;
      }
      
      override public function get jewelryPerk3() : String
      {
         return this.jewelry3.perk;
      }
      
      override public function get jewelryValue3() : Number
      {
         return this.jewelry3.value;
      }
      
      override public function get jewelryName4() : String
      {
         return this.jewelry4.name;
      }
      
      override public function get jewelryEffectId4() : Number
      {
         return this.jewelry4.effectId;
      }
      
      override public function get jewelryEffectMagnitude4() : Number
      {
         return this.jewelry4.effectMagnitude;
      }
      
      override public function get jewelryPerk4() : String
      {
         return this.jewelry4.perk;
      }
      
      override public function get jewelryValue4() : Number
      {
         return this.jewelry4.value;
      }
      
      public function isUdefeatedKingSignetEquipped() : Boolean
      {
         return this.jewelry1 == game.jewelries.UNDKINS || this.jewelry2 == game.jewelries.UNDKINS || this.jewelry3 == game.jewelries.UNDKINS || this.jewelry4 == game.jewelries.UNDKINS;
      }
      
      override public function get vehiclesName() : String
      {
         return this.vehicles.name;
      }
      
      override public function get vehiclesEffectId() : Number
      {
         return this.vehicles.effectId;
      }
      
      override public function get vehiclesEffectMagnitude() : Number
      {
         return this.vehicles.effectMagnitude;
      }
      
      override public function get vehiclesPerk() : String
      {
         return this.vehicles.perk;
      }
      
      override public function get vehiclesValue() : Number
      {
         return this.vehicles.value;
      }
      
      public function isShieldsForShieldBash() : Boolean
      {
         return this.shield == game.shields.BSHIELD || this.shield == game.shields.BUCKLER || this.shield == game.shields.DRGNSHL || this.shield == game.shields.KITE_SH || this.shield == game.shields.TRASBUC || this.shield == game.shields.SPIL_SH || this.shield == game.shields.SANCTYN || this.shield == game.shields.SANCTYL || this.shield == game.shields.SANCTYD || this.shieldPerk == "Large" || this.shieldPerk == "Massive" || (this.shield == game.shields.AETHERS && (AetherTwinsFollowers.AetherTwinsShape == "Human-tier Gauntlets" || AetherTwinsFollowers.AetherTwinsShape == "Sky-tier Gauntlets" || AetherTwinsFollowers.AetherTwinsShape == "Human-tier Dagger and Shield") || this.hasAetherTwinsTierLeftMediumShield() || this.hasAetherTwinsTierLeftLargeShield());
      }
      
      public function isFluidAbsorbingShield() : Boolean
      {
         return this.shield == game.shields.DRGNSHL || this.hasAetherTwinsTierLeftMediumShield();
      }
      
      override public function get shieldName() : String
      {
         return this.shield.name;
      }
      
      override public function get shieldBlock() : Number
      {
         var _loc1_:Number = this.shield.block;
         if(hasPerk(PerkLib.JobKnight))
         {
            if(this.shieldPerk == "Massive")
            {
               _loc1_ += 3;
            }
            else if(this.shieldPerk == "Large" || this.hasAetherTwinsTierLeftLargeShield())
            {
               _loc1_ += 2;
            }
            else
            {
               _loc1_ += 1;
            }
         }
         if(this.hasAetherTwinsTier2() || this.hasAetherTwinsTierS1() || this.hasAetherTwinsTierMedium1() || this.hasAetherTwinsTierLarge1())
         {
            _loc1_ += 4;
         }
         else if(this.hasAetherTwinsTier1() || this.hasAetherTwinsTierS2() || this.hasAetherTwinsTierMedium2() || this.hasAetherTwinsTierLarge2())
         {
            _loc1_ += 2;
         }
         else if(this.shield == game.shields.AETHERS && this.weapon == game.weapons.AETHERD)
         {
            _loc1_ += 1;
         }
         if(hasPerk(PerkLib.PrestigeJobSentinel))
         {
            if(this.shieldPerk == "Massive")
            {
               _loc1_ += 8;
            }
            else if(this.shieldPerk == "Large")
            {
               _loc1_ += 4;
            }
            else
            {
               _loc1_ += 2;
            }
         }
         if(hasPerk(PerkLib.ShieldCombat))
         {
            if(this.shieldPerk == "Massive")
            {
               _loc1_ += 32;
            }
            else if(this.shieldPerk == "Large")
            {
               _loc1_ += 16;
            }
            else
            {
               _loc1_ += 8;
            }
         }
         return Math.round(_loc1_);
      }
      
      override public function get shieldPerk() : String
      {
         return this.shield.perk;
      }
      
      override public function get shieldValue() : Number
      {
         return this.shield.value;
      }
      
      override public function get upperGarmentName() : String
      {
         return this.upperGarment.name;
      }
      
      override public function get upperGarmentPerk() : String
      {
         return this.upperGarment.perk;
      }
      
      override public function get upperGarmentValue() : Number
      {
         return this.upperGarment.value;
      }
      
      override public function get lowerGarmentName() : String
      {
         return this.lowerGarment.name;
      }
      
      override public function get lowerGarmentPerk() : String
      {
         return this.lowerGarment.perk;
      }
      
      override public function get lowerGarmentValue() : Number
      {
         return this.lowerGarment.value;
      }
      
      public function equippedItem(param1:int) : Equipable
      {
         return this._equipment[param1];
      }
      
      public function slotOfEquippedItem(param1:Equipable) : int
      {
         var _loc2_:int = 0;
         var _loc3_:Array = (param1 as Equipable).slots();
         for each(_loc2_ in _loc3_)
         {
            if(this._equipment[_loc2_] == param1)
            {
               return _loc2_;
            }
         }
         return -1;
      }
      
      public function equipmentSlotUnlocked(param1:int) : Boolean
      {
         if(param1 == ItemConstants.SLOT_RING_4)
         {
            return hasPerk(PerkLib.FourthRing);
         }
         if(param1 == ItemConstants.SLOT_RING_3)
         {
            return hasPerk(PerkLib.ThirdRing);
         }
         if(param1 == ItemConstants.SLOT_RING_2)
         {
            return hasPerk(PerkLib.SecondRing);
         }
         return true;
      }
      
      public function slotForItem(param1:Equipable) : int
      {
         var _loc2_:int = 0;
         var _loc3_:Array = (param1 as Equipable).slots();
         if(_loc3_.length == 1)
         {
            _loc2_ = int(_loc3_[0]);
            if(this.equipmentSlotUnlocked(_loc2_) && this.equippedItem(_loc2_).canUnequip(false))
            {
               return _loc2_;
            }
            return -1;
         }
         for each(_loc2_ in _loc3_)
         {
            if(this.equipmentSlotUnlocked(_loc2_) && this.equippedItem(_loc2_).isNothing)
            {
               return _loc2_;
            }
         }
         for each(_loc2_ in _loc3_)
         {
            if(this.equipmentSlotUnlocked(_loc2_) && this.equippedItem(_loc2_).canUnequip(false))
            {
               return _loc2_;
            }
         }
         return -1;
      }
      
      public function countSameEquippedItems(param1:Equipable) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         for each(_loc3_ in param1.slots())
         {
            if(this.equippedItem(_loc3_) == param1)
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      public function internalEquipItem(param1:int, param2:Equipable, param3:Boolean = true, param4:Boolean = false) : ItemType
      {
         var _loc6_:ItemType = null;
         var _loc7_:Equipable = null;
         if(param2.isNothing)
         {
            return this.internalUnequipItem(param1,param3,param4);
         }
         if(!param4)
         {
            if(!param2.canEquip(param3,param1))
            {
               return null;
            }
         }
         var _loc5_:Equipable = this._equipment[param1];
         if(_loc5_.isNothing)
         {
            _loc6_ = _loc5_;
         }
         else
         {
            _loc6_ = this.internalUnequipItem(param1,param3,param4);
            if(_loc6_ == null)
            {
               return null;
            }
         }
         saveHPRatio();
         if(game.isLoadingSave)
         {
            _loc7_ = param2;
         }
         else
         {
            _loc7_ = param2.beforeEquip(param3,param1);
         }
         if(Boolean(_loc7_) && !_loc7_.isNothing)
         {
            this._equipment[param1] = _loc7_;
            _loc7_.afterEquip(param3,param1);
         }
         restoreHPRatio();
         return _loc6_;
      }
      
      public function internalUnequipItem(param1:int, param2:Boolean = true, param3:Boolean = false) : ItemType
      {
         saveHPRatio();
         var _loc4_:Equipable = this._equipment[param1];
         if(_loc4_.isNothing)
         {
            return _loc4_;
         }
         if(!param3)
         {
            if(!_loc4_.canUnequip(param2))
            {
               return null;
            }
         }
         var _loc5_:ItemType = _loc4_.beforeUnequip(param2,param1);
         if(_loc5_ == null)
         {
            _loc5_ = ItemConstants.EquipmentSlots[param1].nothing();
         }
         this._equipment[param1] = ItemConstants.EquipmentSlots[param1].nothing();
         _loc4_.afterUnequip(param2,param1);
         restoreHPRatio();
         return _loc5_;
      }
      
      public function get armor() : Armor
      {
         return this._equipment[ItemConstants.SLOT_ARMOR] as Armor;
      }
      
      public function setArmor(param1:Armor, param2:Boolean = true, param3:Boolean = false) : Armor
      {
         return this.internalEquipItem(ItemConstants.SLOT_ARMOR,param1,param2,param3) as Armor;
      }
      
      public function unequipArmor(param1:Boolean = true, param2:Boolean = false) : Armor
      {
         return this.internalUnequipItem(ItemConstants.SLOT_ARMOR,param1,param2) as Armor;
      }
      
      public function get weapon() : Weapon
      {
         return this._equipment[ItemConstants.SLOT_WEAPON_MELEE] as Weapon;
      }
      
      public function setWeapon(param1:Weapon, param2:Boolean = true, param3:Boolean = false) : Weapon
      {
         return this.internalEquipItem(ItemConstants.SLOT_WEAPON_MELEE,param1,param2,param3) as Weapon;
      }
      
      public function unequipWeapon(param1:Boolean = true, param2:Boolean = false) : Weapon
      {
         return this.internalUnequipItem(ItemConstants.SLOT_WEAPON_MELEE,param1,param2) as Weapon;
      }
      
      public function get weaponOff() : Weapon
      {
         return this._equipment[ItemConstants.SLOT_WEAPON_MELEE_OFF] as Weapon;
      }
      
      public function setWeaponOff(param1:Weapon, param2:Boolean = true, param3:Boolean = false) : Weapon
      {
         return this.internalEquipItem(ItemConstants.SLOT_WEAPON_MELEE_OFF,param1,param2,param3) as Weapon;
      }
      
      public function unequipWeaponOff(param1:Boolean = true, param2:Boolean = false) : Weapon
      {
         return this.internalUnequipItem(ItemConstants.SLOT_WEAPON_MELEE_OFF,param1,param2) as Weapon;
      }
      
      public function get weaponRange() : WeaponRange
      {
         return this._equipment[ItemConstants.SLOT_WEAPON_RANGED] as WeaponRange;
      }
      
      public function setWeaponRange(param1:WeaponRange, param2:Boolean = true, param3:Boolean = false) : WeaponRange
      {
         return this.internalEquipItem(ItemConstants.SLOT_WEAPON_RANGED,param1,param2,param3) as WeaponRange;
      }
      
      public function unequipWeaponRange(param1:Boolean = true, param2:Boolean = false) : WeaponRange
      {
         return this.internalUnequipItem(ItemConstants.SLOT_WEAPON_RANGED,param1,param2) as WeaponRange;
      }
      
      public function get weaponFlyingSwords() : FlyingSwords
      {
         return this._equipment[ItemConstants.SLOT_FLYING_SWORD] as FlyingSwords;
      }
      
      public function setWeaponFlyingSwords(param1:FlyingSwords, param2:Boolean = true, param3:Boolean = false) : FlyingSwords
      {
         return this.internalEquipItem(ItemConstants.SLOT_FLYING_SWORD,param1,param2,param3) as FlyingSwords;
      }
      
      public function unequipWeaponFlyingSwords(param1:Boolean = true, param2:Boolean = false) : FlyingSwords
      {
         return this.internalUnequipItem(ItemConstants.SLOT_FLYING_SWORD,param1,param2) as FlyingSwords;
      }
      
      public function emptyMiscJewelrySlot() : int
      {
         if(this.miscJewelry2.isNothing)
         {
            return ItemConstants.SLOT_JEWELRY_MISC_2;
         }
         if(this.miscJewelry1.isNothing)
         {
            return ItemConstants.SLOT_JEWELRY_MISC_1;
         }
         return -1;
      }
      
      public function countMiscJewelry(param1:MiscJewelry) : int
      {
         return (this.miscJewelry1 === param1 ? 1 : 0) + (this.miscJewelry2 === param1 ? 1 : 0);
      }
      
      public function get miscJewelry1() : MiscJewelry
      {
         return this._equipment[ItemConstants.SLOT_JEWELRY_MISC_1] as MiscJewelry;
      }
      
      public function setMiscJewelry1(param1:MiscJewelry, param2:Boolean = true, param3:Boolean = false) : MiscJewelry
      {
         return this.internalEquipItem(ItemConstants.SLOT_JEWELRY_MISC_1,param1,param2,param3) as MiscJewelry;
      }
      
      public function unequipMiscJewelry1(param1:Boolean = true, param2:Boolean = false) : MiscJewelry
      {
         return this.internalUnequipItem(ItemConstants.SLOT_JEWELRY_MISC_1,param1,param2) as MiscJewelry;
      }
      
      public function get miscJewelry2() : MiscJewelry
      {
         return this._equipment[ItemConstants.SLOT_JEWELRY_MISC_2] as MiscJewelry;
      }
      
      public function setMiscJewelry2(param1:MiscJewelry, param2:Boolean = true, param3:Boolean = false) : MiscJewelry
      {
         return this.internalEquipItem(ItemConstants.SLOT_JEWELRY_MISC_2,param1,param2,param3) as MiscJewelry;
      }
      
      public function unequipMiscJewelry2(param1:Boolean = true, param2:Boolean = false) : MiscJewelry
      {
         return this.internalUnequipItem(ItemConstants.SLOT_JEWELRY_MISC_2,param1,param2) as MiscJewelry;
      }
      
      public function get headJewelry() : HeadJewelry
      {
         return this._equipment[ItemConstants.SLOT_HEAD] as HeadJewelry;
      }
      
      public function setHeadJewelry(param1:HeadJewelry, param2:Boolean = true, param3:Boolean = false) : HeadJewelry
      {
         return this.internalEquipItem(ItemConstants.SLOT_HEAD,param1,param2,param3) as HeadJewelry;
      }
      
      public function unequipHeadJewelry(param1:Boolean = true, param2:Boolean = false) : HeadJewelry
      {
         return this.internalUnequipItem(ItemConstants.SLOT_HEAD,param1,param2) as HeadJewelry;
      }
      
      public function get necklace() : Necklace
      {
         return this._equipment[ItemConstants.SLOT_NECK] as Necklace;
      }
      
      public function setNecklace(param1:Necklace, param2:Boolean = true, param3:Boolean = false) : Necklace
      {
         return this.internalEquipItem(ItemConstants.SLOT_NECK,param1,param2,param3) as Necklace;
      }
      
      public function unequipNecklace(param1:Boolean = true, param2:Boolean = false) : Necklace
      {
         return this.internalUnequipItem(ItemConstants.SLOT_NECK,param1,param2) as Necklace;
      }
      
      public function emptyJewelrySlot() : int
      {
         if(hasPerk(PerkLib.FourthRing) && this.jewelry4.isNothing)
         {
            return ItemConstants.SLOT_RING_4;
         }
         if(hasPerk(PerkLib.ThirdRing) && this.jewelry3.isNothing)
         {
            return ItemConstants.SLOT_RING_3;
         }
         if(hasPerk(PerkLib.SecondRing) && this.jewelry2.isNothing)
         {
            return ItemConstants.SLOT_RING_2;
         }
         if(this.jewelry1.isNothing)
         {
            return ItemConstants.SLOT_RING_1;
         }
         return -1;
      }
      
      public function countRings(param1:Jewelry) : int
      {
         return (this.jewelry1 === param1 ? 1 : 0) + (this.jewelry2 === param1 ? 1 : 0) + (this.jewelry3 === param1 ? 1 : 0) + (this.jewelry4 === param1 ? 1 : 0);
      }
      
      public function get jewelry1() : Jewelry
      {
         return this._equipment[ItemConstants.SLOT_RING_1] as Jewelry;
      }
      
      public function setJewelry1(param1:Jewelry, param2:Boolean = true, param3:Boolean = false) : Jewelry
      {
         return this.internalEquipItem(ItemConstants.SLOT_RING_1,param1,param2,param3) as Jewelry;
      }
      
      public function unequipJewelry1(param1:Boolean = true, param2:Boolean = false) : Jewelry
      {
         return this.internalUnequipItem(ItemConstants.SLOT_RING_1,param1,param2) as Jewelry;
      }
      
      public function get jewelry2() : Jewelry
      {
         return this._equipment[ItemConstants.SLOT_RING_2] as Jewelry;
      }
      
      public function setJewelry2(param1:Jewelry, param2:Boolean = true, param3:Boolean = false) : Jewelry
      {
         return this.internalEquipItem(ItemConstants.SLOT_RING_2,param1,param2,param3) as Jewelry;
      }
      
      public function unequipJewelry2(param1:Boolean = true, param2:Boolean = false) : Jewelry
      {
         return this.internalUnequipItem(ItemConstants.SLOT_RING_2,param1,param2) as Jewelry;
      }
      
      public function get jewelry3() : Jewelry
      {
         return this._equipment[ItemConstants.SLOT_RING_3] as Jewelry;
      }
      
      public function setJewelry3(param1:Jewelry, param2:Boolean = true, param3:Boolean = false) : Jewelry
      {
         return this.internalEquipItem(ItemConstants.SLOT_RING_3,param1,param2,param3) as Jewelry;
      }
      
      public function unequipJewelry3(param1:Boolean = true, param2:Boolean = false) : Jewelry
      {
         return this.internalUnequipItem(ItemConstants.SLOT_RING_3,param1,param2) as Jewelry;
      }
      
      public function get jewelry4() : Jewelry
      {
         return this._equipment[ItemConstants.SLOT_RING_4] as Jewelry;
      }
      
      public function setJewelry4(param1:Jewelry, param2:Boolean = true, param3:Boolean = false) : Jewelry
      {
         return this.internalEquipItem(ItemConstants.SLOT_RING_4,param1,param2,param3) as Jewelry;
      }
      
      public function unequipJewelry4(param1:Boolean = true, param2:Boolean = false) : Jewelry
      {
         return this.internalUnequipItem(ItemConstants.SLOT_RING_4,param1,param2) as Jewelry;
      }
      
      public function get shield() : Shield
      {
         return this._equipment[ItemConstants.SLOT_SHIELD] as Shield;
      }
      
      public function setShield(param1:Shield, param2:Boolean = true, param3:Boolean = false) : Shield
      {
         return this.internalEquipItem(ItemConstants.SLOT_SHIELD,param1,param2,param3) as Shield;
      }
      
      public function unequipShield(param1:Boolean = true, param2:Boolean = false) : Shield
      {
         return this.internalUnequipItem(ItemConstants.SLOT_SHIELD,param1,param2) as Shield;
      }
      
      public function get upperGarment() : Undergarment
      {
         return this._equipment[ItemConstants.SLOT_UNDER_TOP] as Undergarment;
      }
      
      public function setUnderTop(param1:Undergarment, param2:Boolean = true, param3:Boolean = false) : Undergarment
      {
         return this.internalEquipItem(ItemConstants.SLOT_UNDER_TOP,param1,param2,param3) as Undergarment;
      }
      
      public function unequipUnderTop(param1:Boolean = true, param2:Boolean = false) : Undergarment
      {
         return this.internalUnequipItem(ItemConstants.SLOT_UNDER_TOP,param1,param2) as Undergarment;
      }
      
      public function get lowerGarment() : Undergarment
      {
         return this._equipment[ItemConstants.SLOT_UNDER_BOTTOM] as Undergarment;
      }
      
      public function setUnderBottom(param1:Undergarment, param2:Boolean = true, param3:Boolean = false) : Undergarment
      {
         return this.internalEquipItem(ItemConstants.SLOT_UNDER_BOTTOM,param1,param2,param3) as Undergarment;
      }
      
      public function unequipUnderBottom(param1:Boolean = true, param2:Boolean = false) : Undergarment
      {
         return this.internalUnequipItem(ItemConstants.SLOT_UNDER_BOTTOM,param1,param2) as Undergarment;
      }
      
      public function get vehicles() : Vehicles
      {
         return this._equipment[ItemConstants.SLOT_VEHICLE] as Vehicles;
      }
      
      public function setVehicle(param1:Vehicles, param2:Boolean = true, param3:Boolean = false) : Vehicles
      {
         return this.internalEquipItem(ItemConstants.SLOT_VEHICLE,param1,param2,param3) as Vehicles;
      }
      
      public function unequipVehicle(param1:Boolean = true, param2:Boolean = false) : Vehicles
      {
         return this.internalUnequipItem(ItemConstants.SLOT_VEHICLE,param1,param2) as Vehicles;
      }
      
      public function humanBodyCultivators() : Number
      {
         var _loc1_:Number = 1;
         if(perkv1(IMutationsLib.HumanBonesIM) >= 2 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 0.5;
         }
         if(perkv1(IMutationsLib.HumanBonesIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 0.5;
         }
         if(perkv1(IMutationsLib.HumanBonesIM) >= 4 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 0.5;
         }
         return _loc1_;
      }
      
      public function numberOfPotions(param1:PotionType) : Number
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.potions.length)
         {
            if(this.potions[_loc2_].type == param1)
            {
               return this.potions[_loc2_].count;
            }
            _loc2_++;
         }
         return 0;
      }
      
      public function setNumberOfPotions(param1:PotionType, param2:Number) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < this.potions.length)
         {
            if(this.potions[_loc3_].type == param1)
            {
               if(param2 <= 0)
               {
                  this.potions.splice(_loc3_,1);
               }
               else
               {
                  this.potions[_loc3_].count = param2;
               }
               return;
            }
            _loc3_++;
         }
         if(param2 > 0)
         {
            this.potions.push({
               "type":param1,
               "count":param2
            });
         }
      }
      
      public function changeNumberOfPotions(param1:PotionType, param2:Number) : void
      {
         this.setNumberOfPotions(param1,this.numberOfPotions(param1) + param2);
      }
      
      override public function lustPercent() : Number
      {
         var _loc1_:Number = 100;
         var _loc2_:Number = 25;
         if(hasPerk(PerkLib.CorruptedLibido))
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.Acclimation))
         {
            _loc1_ -= 15;
         }
         if(hasPerk(PerkLib.PurityBlessing))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.ResistanceI))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.ResistanceII))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.ResistanceIII))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.ResistanceIV))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.ResistanceV))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.ResistanceVI))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.PewWarmer))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.Acolyte))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.Priest))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.Pastor))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.Saint))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.Cardinal))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.Pope))
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.LactaBovinaOvariesIM) >= 2 && hasVagina())
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.LactaBovinaOvariesIM) >= 4 && hasVagina())
         {
            _loc1_ -= 10;
         }
         if(perkv1(IMutationsLib.MinotaurTesticlesIM) >= 2 && hasCock())
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.MinotaurTesticlesIM) >= 4 && hasCock())
         {
            _loc1_ -= 10;
         }
         if(perkv1(IMutationsLib.HumanOvariesIM) >= 1 && hasVagina() && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ -= 5 * perkv1(IMutationsLib.HumanOvariesIM);
         }
         if(perkv1(IMutationsLib.HumanTesticlesIM) >= 1 && hasCock() && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ -= 5 * perkv1(IMutationsLib.HumanTesticlesIM);
         }
         if(hasPerk(PerkLib.UnicornBlessing) && cor <= 20 || hasPerk(PerkLib.BicornBlessing) && cor >= 80)
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.ChiReflowLust))
         {
            _loc1_ -= UmasShop.NEEDLEWORK_LUST_LUST_RESIST;
         }
         if(this.headjewelryEffectId == HeadJewelryLib.MODIFIER_LUST_R)
         {
            _loc1_ -= this.headjewelryEffectMagnitude;
         }
         if(this.necklaceEffectId == NecklaceLib.MODIFIER_LUST_R)
         {
            _loc1_ -= this.necklaceEffectMagnitude;
         }
         if(this.jewelry1.hasBuff("res_lust") && this.jewelry2.hasBuff("res_lust") && this.jewelry3.hasBuff("res_lust") && this.jewelry4.hasBuff("res_lust") && this.headjewelryEffectId == HeadJewelryLib.MODIFIER_LUST_R && this.necklaceEffectId == NecklaceLib.MODIFIER_LUST_R)
         {
            _loc1_ -= 15;
         }
         if(BelisaFollower.HolyBand2 > 0)
         {
            _loc1_ -= 10 * BelisaFollower.HolyBand2;
         }
         if(hasPerk(PerkLib.AlteredAnima))
         {
            _loc1_ += 20;
         }
         if(_loc1_ >= 100)
         {
            _loc1_ = 100;
         }
         if(_loc1_ < _loc2_)
         {
            _loc1_ = _loc2_;
         }
         if(statusEffectv1(StatusEffects.BlackCatBeer) > 0)
         {
            if(_loc1_ >= 80)
            {
               _loc1_ = 100;
            }
            else
            {
               _loc1_ += 20;
            }
         }
         _loc1_ += Math.round(perkv1(PerkLib.PentUp) / 2);
         if((hasStatusEffect(StatusEffects.BimboChampagne) || hasPerk(PerkLib.BimboBody)) && _loc1_ > 0)
         {
            _loc1_ *= 0.75;
         }
         if(hasPerk(PerkLib.BroBody) && _loc1_ > 0)
         {
            _loc1_ *= 0.75;
         }
         if(hasPerk(PerkLib.FutaForm) && _loc1_ > 0)
         {
            _loc1_ *= 0.75;
         }
         if(hasPerk(PerkLib.OmnibusGift))
         {
            _loc1_ *= 0.85;
         }
         if(hasStatusEffect(StatusEffects.BlessingOfDivineFera))
         {
            _loc1_ *= 0.85;
         }
         if(hasPerk(PerkLib.LuststickAdapted))
         {
            _loc1_ *= 0.9;
         }
         if(hasPerk(PerkLib.PureAndLoving))
         {
            _loc1_ *= 0.95;
         }
         if(hasStatusEffect(StatusEffects.Berzerking))
         {
            _loc1_ *= 0.9;
         }
         if(CombatAbilities.Overlimit.isActive())
         {
            _loc1_ *= 0.9;
         }
         if(CombatAbilities.FieryRage.isActive())
         {
            if(hasPerk(PerkLib.ElementalMajesty))
            {
               _loc1_ *= 0.8;
            }
            else
            {
               _loc1_ *= 0.9;
            }
         }
         if(TyrantiaFollower.TyrantiaTrainingSessions >= 25 && lust100 >= 50)
         {
            if(lust100 >= 100)
            {
               _loc1_ *= 0.3;
            }
            else if(lust100 >= 51)
            {
               _loc1_ *= 1 - (lust100 - 30) * 0.01;
            }
            else
            {
               _loc1_ *= 0.8;
            }
         }
         if(this.jewelryEffectId == JewelryLib.PURITY)
         {
            _loc1_ *= 1 - this.jewelryEffectMagnitude / 100;
         }
         if(this.armor == game.armors.DBARMOR)
         {
            _loc1_ *= 0.9;
         }
         if(this.weapon == game.weapons.HNTCANE)
         {
            _loc1_ *= 0.75;
         }
         if(this.weapon == game.weapons.PURITAS || this.weapon == game.weapons.ASCENSU)
         {
            _loc1_ *= 0.9;
         }
         if(this.vehiclesName == "Giant Slayer Mech")
         {
            _loc1_ *= 0.25;
         }
         var _loc3_:StatusEffectClass = statusEffectByType(StatusEffects.UmasMassage);
         if(_loc3_)
         {
            if(_loc3_.value1 == UmasShop.MASSAGE_RELIEF || _loc3_.value1 == UmasShop.MASSAGE_LUST)
            {
               _loc1_ *= _loc3_.value2;
            }
         }
         if(statusEffectv1(StatusEffects.Maleficium) > 0)
         {
            if(perkv1(IMutationsLib.ObsidianHeartIM) >= 3)
            {
               if(perkv1(IMutationsLib.ObsidianHeartIM) >= 3)
               {
                  if(_loc1_ >= 85)
                  {
                     _loc1_ = 100;
                  }
                  else
                  {
                     _loc1_ += 15;
                  }
               }
               else if(_loc1_ >= 70)
               {
                  _loc1_ = 100;
               }
               else
               {
                  _loc1_ += 30;
               }
            }
            else if(_loc1_ >= 50)
            {
               _loc1_ = 100;
            }
            else
            {
               _loc1_ += 50;
            }
         }
         if(hasStatusEffect(StatusEffects.Aegis))
         {
            _loc1_ *= 0.5;
         }
         _loc1_ = Math.round(_loc1_);
         if(hasStatusEffect(StatusEffects.Lustzerking) && !hasPerk(PerkLib.ColdLust))
         {
            _loc1_ = 100;
         }
         if(hasStatusEffect(StatusEffects.BlazingBattleSpirit) || CombatAbilities.MomentofClarity.isActive())
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      public function enemiesImmuneToLustResistanceDebuff() : Boolean
      {
         return CoC.instance.monster.hasPerk(PerkLib.EnemyTrueAngel) || flags[kFLAGS.ZENJI_PROGRESS] == -1;
      }
      
      public function enemiesThatAreMindless() : Boolean
      {
         return CoC.instance.monster.hasPerk(PerkLib.EnemyConstructType) && !CoC.instance.monster.hasPerk(PerkLib.Sentience) || CoC.instance.monster.hasPerk(PerkLib.EnemyFeralType);
      }
      
      public function jewelryAttackModifier() : Number
      {
         var _loc1_:Number = 1;
         if(this.jewelryEffectId == JewelryLib.MODIFIER_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         if(this.jewelryEffectId2 == JewelryLib.MODIFIER_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         if(this.jewelryEffectId3 == JewelryLib.MODIFIER_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         if(this.jewelryEffectId4 == JewelryLib.MODIFIER_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         if(this.headjewelryEffectId == HeadJewelryLib.MODIFIER_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         if(this.necklaceEffectId == NecklaceLib.MODIFIER_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         return _loc1_;
      }
      
      public function jewelryRangeModifier() : Number
      {
         var _loc1_:Number = 1;
         if(this.jewelryEffectId == JewelryLib.MODIFIER_R_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         if(this.jewelryEffectId2 == JewelryLib.MODIFIER_R_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         if(this.jewelryEffectId3 == JewelryLib.MODIFIER_R_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         if(this.jewelryEffectId4 == JewelryLib.MODIFIER_R_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         if(this.headjewelryEffectId == HeadJewelryLib.MODIFIER_R_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         if(this.necklaceEffectId == NecklaceLib.MODIFIER_R_ATTACK_POWER)
         {
            _loc1_ *= 1 + this.jewelryEffectMagnitude / 100;
         }
         return _loc1_;
      }
      
      public function effectiveLibido() : Number
      {
         var _loc1_:Object = this.getAllMinStats();
         var _loc2_:Number = lib;
         var _loc3_:Number = 1;
         if(perkv1(IMutationsLib.MinotaurTesticlesIM) >= 4 && hasCock())
         {
            _loc3_ -= 0.05;
         }
         if(perkv1(IMutationsLib.LactaBovinaOvariesIM) >= 4 && hasVagina())
         {
            _loc3_ -= 0.05;
         }
         if(perkv1(IMutationsLib.HumanTesticlesIM) >= 4 && hasCock())
         {
            _loc3_ -= 0.05;
         }
         if(perkv1(IMutationsLib.HumanOvariesIM) >= 4 && hasVagina())
         {
            _loc3_ -= 0.05;
         }
         if(_loc3_ < 0.05)
         {
            _loc3_ = 0.05;
         }
         _loc2_ = Math.round(_loc2_ * _loc3_);
         if(_loc2_ < _loc1_.lib)
         {
            _loc2_ = Number(_loc1_.lib);
         }
         return _loc2_;
      }
      
      public function effectiveSensitivity() : Number
      {
         var _loc1_:Object = this.getAllMinStats();
         var _loc2_:Number = sens;
         var _loc3_:Number = 1;
         if(hasPerk(PerkLib.Desensitization))
         {
            _loc3_ -= 0.05;
         }
         if(hasPerk(PerkLib.GreaterDesensitization))
         {
            _loc3_ -= 0.1;
         }
         if(hasPerk(PerkLib.EpicDesensitization))
         {
            _loc3_ -= 0.15;
         }
         if(hasPerk(PerkLib.LegendaryDesensitization))
         {
            _loc3_ -= 0.2;
         }
         if(hasPerk(PerkLib.MythicalDesensitization))
         {
            _loc3_ -= 0.25;
         }
         if(hasPerk(PerkLib.SensoryOverloadAdaptation))
         {
            _loc3_ -= 0.1;
         }
         if(_loc3_ < 0.05)
         {
            _loc3_ = 0.05;
         }
         _loc2_ = Math.round(_loc2_ * _loc3_);
         if(_loc2_ < _loc1_.sens)
         {
            _loc2_ = Number(_loc1_.sens);
         }
         return _loc2_;
      }
      
      public function bouncybodyDR() : Number
      {
         var _loc1_:Number = 0.25;
         if(perkv1(IMutationsLib.NaturalPunchingBagIM) >= 1)
         {
            _loc1_ += 0.05;
         }
         if(perkv1(IMutationsLib.NaturalPunchingBagIM) >= 2)
         {
            _loc1_ += 0.1;
         }
         if(perkv1(IMutationsLib.NaturalPunchingBagIM) >= 3)
         {
            _loc1_ += 0.2;
         }
         return _loc1_;
      }
      
      public function wrathFromHPmulti() : Number
      {
         var _loc1_:Number = 1;
         _loc1_ *= this.effectiveSensitivity() * (1 / 100);
         if(hasPerk(PerkLib.FuelForTheFire))
         {
            _loc1_ *= 2;
         }
         if(perkv1(IMutationsLib.HumanAdrenalGlandsIM) >= 4)
         {
            _loc1_ *= 2;
         }
         return _loc1_;
      }
      
      public function wrathFromBeenPunchingBag(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         if(param1 > 0)
         {
            _loc2_ = 0;
            _loc2_ += Math.sqrt(param1 / 100);
            _loc2_ = Math.round(_loc2_ * this.wrathFromHPmulti());
            if(_loc2_ > 0)
            {
               this.pc.WrathChange(_loc2_);
            }
         }
      }
      
      public function pcCanSkywalk() : Boolean
      {
         return hasPerk(PerkLib.Skywalk) || this.necklace == game.necklaces.WBCOLLAR && isTaur();
      }
      
      public function manaShieldAbsorbMagic(param1:Number, param2:Boolean = false) : Number
      {
         return this.manaShieldAbsorb(param1,param2,true);
      }
      
      public function manaShieldAbsorb(param1:Number, param2:Boolean = false, param3:Boolean = false) : Number
      {
         var _loc4_:Number = 1;
         var _loc5_:Number = 0;
         if(hasPerk(PerkLib.ImprovedManaShield))
         {
            _loc4_ *= 0.25;
         }
         if(param3)
         {
            _loc4_ *= 0.2;
         }
         if(hasPerk(PerkLib.DefensiveStaffChanneling) && (this.weapon.isStaffType() || this.weaponOff.isStaffType() || this.weapon.isWandType() || this.weaponOff.isWandType() || this.isPartiallyStaffTypeWeapon()))
         {
            _loc4_ *= 0.5;
         }
         mana -= param1 * _loc4_;
         if(mana < 0)
         {
            if(!(hasStatusEffect(StatusEffects.Defend) && hasPerk(PerkLib.GreySageIntelligence)))
            {
               _loc5_ = Math.round(-mana / _loc4_);
            }
            mana = 0;
         }
         if(param2)
         {
            SceneLib.combat.CommasForDigits(param1 - _loc5_,false,"Absorbed ");
         }
         game.mainViewManager.showStatDown("mana");
         dynStats("lus",0);
         return _loc5_;
      }
      
      public function bloodShieldAbsorb(param1:Number, param2:Boolean = false) : Number
      {
         var _loc3_:Number = NaN;
         if(hasPerk(PerkLib.BloodAffinity))
         {
            param1 = Math.round(param1 * 0.5);
         }
         if(hasPerk(PerkLib.WayOfTheBlood))
         {
            param1 = Math.round(param1 * (1 - 0.05 * this.progressBloodDemon()));
         }
         if(param1 <= statusEffectv1(StatusEffects.BloodShield))
         {
            addStatusValue(StatusEffects.BloodShield,1,-param1);
            if(param2)
            {
               SceneLib.combat.CommasForDigits(param1,false,"Absorbed ");
            }
            return 0;
         }
         _loc3_ = statusEffectv1(StatusEffects.BloodShield);
         param1 -= _loc3_;
         if(param2)
         {
            SceneLib.combat.CommasForDigits(_loc3_,false,"Absorbed ");
         }
         removeStatusEffect(StatusEffects.BloodShield);
         return param1;
      }
      
      public function hydraBloodSplash() : void
      {
         var _loc1_:Number = 1;
         if(hasPerk(PerkLib.ImprovedVenomGlandSu))
         {
            _loc1_ *= 2;
         }
         CoC.instance.monster.statStore.addBuffObject({
            "str":-_loc1_,
            "spe":-_loc1_
         },"Poison",{"text":"Poison"});
         if(CoC.instance.monster.hasStatusEffect(StatusEffects.NagaVenom))
         {
            CoC.instance.monster.addStatusValue(StatusEffects.NagaVenom,2,2);
            CoC.instance.monster.addStatusValue(StatusEffects.NagaVenom,1,_loc1_);
         }
         else
         {
            CoC.instance.monster.createStatusEffect(StatusEffects.NagaVenom,_loc1_,2,0,0);
         }
      }
      
      public function wyrmRuinousBlood() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = 0.02;
         if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 2)
         {
            _loc1_ += 0.02;
         }
         if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 3)
         {
            _loc1_ += 0.04;
         }
         if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 4)
         {
            _loc1_ += 0.08;
         }
         _loc1_ *= CoC.instance.monster.str;
         CoC.instance.monster.statStore.addBuffObject({"str":-_loc1_},"Ruinous Blood",{"text":"Ruinous Blood"});
         if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 2)
         {
            if(!CoC.instance.monster.hasStatusEffect(StatusEffects.WyrmRuinousBlood))
            {
               CoC.instance.monster.createStatusEffect(StatusEffects.WyrmRuinousBlood,5,1,0,0);
            }
            else
            {
               CoC.instance.monster.addStatusValue(StatusEffects.WyrmRuinousBlood,2,1);
               CoC.instance.monster.changeStatusValue(StatusEffects.WyrmRuinousBlood,1,5);
            }
         }
         if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 3)
         {
            _loc2_ = 1;
            if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 4)
            {
               _loc2_ += 1;
            }
            if(CoC.instance.monster.hasStatusEffect(StatusEffects.CorpseExplosion))
            {
               if(CoC.instance.monster.statusEffectv1(StatusEffects.CorpseExplosion) + _loc2_ > 99)
               {
                  CoC.instance.monster.changeStatusValue(StatusEffects.CorpseExplosion,1,99);
               }
               else
               {
                  CoC.instance.monster.addStatusValue(StatusEffects.CorpseExplosion,1,_loc2_);
               }
            }
            else
            {
               CoC.instance.monster.createStatusEffect(StatusEffects.CorpseExplosion,_loc2_,0,0,0);
            }
         }
      }
      
      public function toughnessDamageMultiplier() : Number
      {
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         if(hasPerk(PerkLib.EmptyVessel) && soulforce >= Math.round(maxSoulforce() * 0.6))
         {
            if(hasPerk(PerkLib.SpiritualHunger))
            {
               _loc3_ += 6;
            }
            _loc3_ += 3;
         }
         if(hasPerk(PerkLib.GlacialBlockade) && CoC.instance.monster.monsterIsFrostbiten())
         {
            _loc3_ += 10;
         }
         if(hasStatusEffect(StatusEffects.FerroPellis))
         {
            _loc3_ += 20;
         }
         if(hasPerk(PerkLib.JobGuardian))
         {
            _loc3_ += 1;
         }
         if(hasPerk(PerkLib.TankI))
         {
            _loc3_ += 1;
         }
         if(hasPerk(PerkLib.TankII))
         {
            _loc3_ += 1;
         }
         if(hasPerk(PerkLib.TankIII))
         {
            _loc3_ += 1;
         }
         if(hasPerk(PerkLib.TankIV))
         {
            _loc3_ += 2;
         }
         if(hasPerk(PerkLib.TankV))
         {
            _loc3_ += 2;
         }
         if(hasPerk(PerkLib.TankVI))
         {
            _loc3_ += 2;
         }
         if(hasPerk(PerkLib.RefinedBodyI))
         {
            _loc3_ += 2;
         }
         if(hasPerk(PerkLib.RefinedBodyII))
         {
            _loc3_ += 2;
         }
         if(hasPerk(PerkLib.RefinedBodyIII))
         {
            _loc3_ += 2;
         }
         if(hasPerk(PerkLib.RefinedBodyIV))
         {
            _loc3_ += 3;
         }
         if(hasPerk(PerkLib.RefinedBodyV))
         {
            _loc3_ += 3;
         }
         if(hasPerk(PerkLib.RefinedBodyVI))
         {
            _loc3_ += 3;
         }
         if(hasPerk(PerkLib.JobKnight))
         {
            _loc3_ += 2;
         }
         if(hasPerk(PerkLib.ShieldMastery))
         {
            _loc3_ += 2;
         }
         if(hasPerk(PerkLib.ArmorMaster))
         {
            _loc3_ += 2;
         }
         if(hasPerk(PerkLib.HeavyArmorProficiency))
         {
            _loc3_ += 3;
         }
         if(hasPerk(PerkLib.ShieldExpertise))
         {
            _loc3_ += 3;
         }
         if(hasPerk(PerkLib.Juggernaut))
         {
            _loc3_ += 4;
         }
         if(hasPerk(PerkLib.ShieldHarmony))
         {
            _loc3_ += 4;
         }
         if(hasPerk(PerkLib.ShieldGrandmastery))
         {
            _loc3_ += 5;
         }
         if(hasPerk(PerkLib.ShieldWard))
         {
            _loc3_ += 6;
         }
         if(hasPerk(PerkLib.JobDefender))
         {
            _loc3_ += 3;
         }
         if(hasPerk(PerkLib.ImmovableObject))
         {
            _loc3_ += 3;
         }
         if(hasPerk(PerkLib.Resolute))
         {
            _loc3_ += 3;
         }
         if(hasPerk(PerkLib.DefenceStance))
         {
            _loc3_ += 4;
         }
         if(hasPerk(PerkLib.Lifeline))
         {
            _loc3_ += 4;
         }
         if(hasPerk(PerkLib.MasteredDefenceStance))
         {
            _loc3_ += 5;
         }
         if(hasPerk(PerkLib.GoliathI))
         {
            _loc3_ += 5;
         }
         if(hasPerk(PerkLib.GoliathII))
         {
            _loc3_ += 5;
         }
         if(hasPerk(PerkLib.GoliathIII))
         {
            _loc3_ += 5;
         }
         if(hasPerk(PerkLib.ImprovedLifeline))
         {
            _loc3_ += 5;
         }
         if(hasPerk(PerkLib.PerfectDefenceStance))
         {
            _loc3_ += 6;
         }
         if(hasPerk(PerkLib.GoliathIV))
         {
            _loc3_ += 6;
         }
         if(hasPerk(PerkLib.GoliathV))
         {
            _loc3_ += 6;
         }
         if(hasPerk(PerkLib.GoliathVI))
         {
            _loc3_ += 6;
         }
         if(hasPerk(PerkLib.CheetahI))
         {
            _loc3_ += 7;
         }
         if(hasPerk(PerkLib.CheetahII))
         {
            _loc3_ += 7;
         }
         if(hasPerk(PerkLib.CheetahIII))
         {
            _loc3_ += 7;
         }
         if(hasPerk(PerkLib.ImprovedLifeline))
         {
            _loc3_ += 7;
         }
         if(hasPerk(PerkLib.CheetahIV))
         {
            _loc3_ += 8;
         }
         if(hasPerk(PerkLib.CheetahV))
         {
            _loc3_ += 8;
         }
         if(hasPerk(PerkLib.CheetahVI))
         {
            _loc3_ += 8;
         }
         if(hasPerk(PerkLib.EpicLifeline))
         {
            _loc3_ += 9;
         }
         if(hasPerk(PerkLib.PrestigeJobSentinel))
         {
            _loc3_ += 10;
         }
         if(hasPerk(PerkLib.AbsoluteBash))
         {
            _loc3_ += 10;
         }
         if(hasPerk(PerkLib.SteelImpact))
         {
            _loc3_ += 11;
         }
         if(hasPerk(PerkLib.ShieldCombat))
         {
            _loc3_ += 12;
         }
         if(hasPerk(PerkLib.SecondWind))
         {
            _loc3_ += 13;
         }
         if(hasPerk(PerkLib.BrutalOpening))
         {
            _loc3_ += 14;
         }
         if(hasPerk(PerkLib.LingeringOpening))
         {
            _loc3_ += 15;
         }
         if(perkv1(IMutationsLib.DrakeBonesIM) >= 4)
         {
            _loc3_ += 25;
         }
         _loc4_ += _loc1_;
         _loc4_ += _loc2_;
         _loc4_ += _loc3_;
         if(_loc4_ < 1)
         {
            _loc4_ = 1;
         }
         return _loc4_;
      }
      
      public function difficultyDamageMultiplier(param1:Number) : Number
      {
         var _loc2_:Number = 1;
         if(flags[kFLAGS.EASY_MODE_ENABLE_FLAG] == 1)
         {
            _loc2_ *= 0.1;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 1)
         {
            _loc2_ *= 2;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 2)
         {
            _loc2_ *= 3;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 3)
         {
            _loc2_ *= 6;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 4)
         {
            _loc2_ *= 16;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 5)
         {
            _loc2_ *= 61;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 6)
         {
            _loc2_ *= 61;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] >= 7)
         {
            _loc2_ *= 61;
         }
         return param1 * _loc2_;
      }
      
      public function takeDamage(param1:Number, param2:Number = 0, param3:Boolean = false, param4:Number = 1, param5:Boolean = false) : Number
      {
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         if(CoC.instance.inCombat && SceneLib.combat.zenniEnemyAction)
         {
            if(!SceneLib.combat.zenniEnemyAreaAttack && SceneLib.combat.zenniEnemyTargetsFollower)
            {
               if(SceneLib.zenniScene.familyCompanionAlive())
               {
                  SceneLib.zenniScene.redirectFamilyCompanionDamage(param1,param2,param4);
                  return 0;
               }
            }
            if(SceneLib.combat.zenniEnemyAreaAttack && SceneLib.zenniScene.hasActiveFamilyCompanion())
            {
               SceneLib.zenniScene.redirectFamilyCompanionDamage(param1,param2,param4);
            }
         }
         param1 = this.difficultyDamageMultiplier(param1);
         param1 *= 1 / this.toughnessDamageMultiplier();
         if(param2 == 0 && param5 && hasStatusEffect(StatusEffects.Pacisci))
         {
            param1 *= 0;
         }
         var _loc6_:Boolean = false;
         var _loc7_:Array = [];
         if(CoC.instance.monster.hasStatusEffect(StatusEffects.EnergyDrain))
         {
            param1 *= 0.75;
         }
         if(hasStatusEffect(StatusEffects.GreenCovenant))
         {
            param1 *= 0.25;
         }
         if(CoC.instance.monster.hasStatusEffect(StatusEffects.BloodShower))
         {
            param1 *= 0.2;
         }
         if(CoC.instance.monster.hasStatusEffect(StatusEffects.CorpseExplosion))
         {
            param1 *= 1 - 0.01 * CoC.instance.monster.statusEffectv1(StatusEffects.CorpseExplosion);
         }
         if(hasPerk(PerkLib.Comradery) && this.companionsInPCParty())
         {
            if(this.companionsInPcPartyCount() < 10)
            {
               param1 *= 1 - 0.1 * this.companionsInPcPartyCount();
            }
            else
            {
               param1 *= 0;
            }
         }
         if(hasPerk(PerkLib.AlteredAnima) && cor >= 20)
         {
            param1 *= 1 - 0.05 * Math.round((cor - 10) / 20);
         }
         param1 = Math.round(param1);
         var _loc8_:int = param1 > 0 && param1 < 1 ? 1 : int(param1);
         if(param1 > 0)
         {
            _loc9_ = 0;
            if(this.minionOrHenchmanBasedInvulnerabilityFrame())
            {
               while(_loc9_ < param4)
               {
                  this.minionOrHenchmanBasedInvulnerabilityFrameTexts();
                  _loc9_++;
               }
               param1 = 0;
            }
            else if(hasStatusEffect(StatusEffects.TurquoiseBandProtection))
            {
               _loc9_ = 0;
               while(_loc9_ < param4)
               {
                  SceneLib.combat.triggeredTurquoiseBandProtectionTexts();
                  _loc9_++;
               }
               param1 = 0;
            }
            _loc10_ = 1;
            if(CombatAbilities.AdamantineShell.isActive())
            {
               if(hasPerk(PerkLib.ElementalMajesty))
               {
                  _loc10_ *= 0.5;
               }
               else
               {
                  _loc10_ *= 0.25;
               }
            }
            if(hasStatusEffect(StatusEffects.BoneArmor))
            {
               _loc10_ *= 0.5;
            }
            _loc9_ = 0;
            while(_loc9_ < param4)
            {
               _loc11_ = param1;
               if(_loc11_ > 0 && flags[kFLAGS.ZENNI_PARTY_GUARD] > 0 && CoC.instance.inCombat && SceneLib.combat.zenniEnemyAction && SceneLib.zenniScene.familyCompanionAlive() && !CombatAbilities.TrueEvasion.isActive())
               {
                  _loc11_ = Math.round(_loc11_ * (int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 1 ? 0.7 : 0.85));
                  flags[kFLAGS.ZENNI_PARTY_GUARD] = int(flags[kFLAGS.ZENNI_PARTY_GUARD]) - 1;
                  this.outputText(SceneLib.zenniScene.activeFamilyCompanionName() + " catches part of the blow, softening the impact. ");
               }
               if(hasStatusEffect(StatusEffects.ManaShield))
               {
                  if(hasPerk(PerkLib.ArcaneShielding))
                  {
                     if(param2 < 4)
                     {
                        _loc11_ = this.manaShieldAbsorb(_loc11_,param3);
                     }
                     else
                     {
                        _loc11_ = this.manaShieldAbsorbMagic(_loc11_,param3);
                     }
                  }
                  else
                  {
                     _loc11_ = this.manaShieldAbsorb(_loc11_,param3);
                  }
               }
               else if(_loc11_ > 0 && hasStatusEffect(StatusEffects.BloodShield))
               {
                  _loc11_ = this.bloodShieldAbsorb(_loc11_,param3);
               }
               if(_loc11_ > 0)
               {
                  _loc7_.push(_loc11_ * _loc10_);
               }
               _loc9_++;
            }
            if(!CombatAbilities.TrueEvasion.isActive())
            {
               _loc12_ = 1;
               param1 = 0;
               param4 = _loc7_.length;
               switch(param2)
               {
                  case 0:
                  case 1:
                  case 2:
                  case 3:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.SlimeFluidIM) >= 3 && !isFlying() && !CoC.instance.monster.isFlying())
                        {
                           _loc6_ = true;
                           CoC.instance.monster.teased(SceneLib.combat.teases.teaseBaseLustDamage() * CoC.instance.monster.lustVuln);
                        }
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentArmor() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentArmor();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reducePhysDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 4:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentMRes() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentMRes();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reduceMagicDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 5:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentMRes() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentMRes();
                        if(hasPerk(PerkLib.WalpurgisIzaliaRobe))
                        {
                           _loc12_ = _loc12_ / 4 * 3;
                        }
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reduceFireDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 6:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentMRes() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentMRes();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reduceIceDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 7:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentMRes() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentMRes();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reduceLightningDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 8:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentMRes() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentMRes();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reduceDarknessDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 9:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentMRes() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentMRes();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reducePoisonDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 10:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentMRes() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentMRes();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reduceWindDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 11:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentMRes() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentMRes();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reduceWaterDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 12:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentMRes() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentMRes();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reduceEarthDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 13:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentMRes() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentMRes();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reduceAcidDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 14:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reducePsychicDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  case 15:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reduceTrueDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
                     break;
                  default:
                     if(param1 > 0)
                     {
                        if(perkv1(IMutationsLib.HydraBloodIM) >= 3)
                        {
                           this.hydraBloodSplash();
                        }
                        if(perkv1(IMutationsLib.WyrmCursedBloodIM) >= 1)
                        {
                           this.wyrmRuinousBlood();
                        }
                     }
                     if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH && hp100 < 10)
                     {
                        this.takeLustDamage(10 + this.effectiveSensitivity() / 10,true);
                     }
                     if(this.damagePercentArmor() > 1)
                     {
                        _loc12_ = 1 / this.damagePercentArmor();
                     }
                     _loc9_ = 0;
                     while(_loc9_ < _loc7_.length)
                     {
                        _loc7_[_loc9_] *= _loc12_;
                        _loc7_[_loc9_] = this.reducePhysDamage(_loc7_[_loc9_]);
                        param1 += _loc7_[_loc9_];
                        if(param3)
                        {
                           SceneLib.combat.CommasForDigits(_loc7_[_loc9_]);
                        }
                        _loc9_++;
                     }
               }
               this.wrathFromBeenPunchingBag(param1);
               param1 = Math.round(param1);
               HP -= param1;
               _loc8_ = param1;
               game.mainViewManager.showStatDown("hp");
               dynStats("lus",0);
            }
            if(flags[kFLAGS.MINOTAUR_CUM_REALLY_ADDICTED_STATE] > 0)
            {
               dynStats("lus",int(param1 / 2),"scale",false);
            }
            if(param2 == 0 && flags[kFLAGS.YAMATA_MASOCHIST] > 1 && flags[kFLAGS.AIKO_BOSS_COMPLETE] < 1)
            {
               dynStats("lus",int(param1 / 8),"scale",false);
            }
            if(hasPerk(PerkLib.CorruptedFlesh) && cor >= 80)
            {
               _loc13_ = 0;
               _loc13_ += statusEffectv1(StatusEffects.CorruptedFlesh);
               if(_loc13_ < level)
               {
                  _loc13_ += 1;
               }
               if(hasStatusEffect(StatusEffects.CorruptedFlesh))
               {
                  changeStatusValue(StatusEffects.CorruptedFlesh,1,_loc13_);
               }
               else
               {
                  createStatusEffect(StatusEffects.CorruptedFlesh,_loc13_,0,0,0);
               }
            }
            if(HP < minHP())
            {
               HP = minHP();
            }
         }
         return _loc8_;
      }
      
      public function damagePercentArmor() : Number
      {
         var _loc1_:Number = 1;
         var _loc2_:Number = this.armorDef;
         if(this.shield == game.shields.PRIDWEN)
         {
            _loc2_ += this.shieldBlock;
         }
         if(hasPerk(PerkLib.EmptyVessel) && soulforce >= Math.round(maxSoulforce() * 0.6))
         {
            if(hasPerk(PerkLib.SpiritualHunger))
            {
               _loc1_ += 6;
            }
            _loc1_ += 3;
         }
         if(hasPerk(PerkLib.GlacialBlockade) && CoC.instance.monster.monsterIsFrostbiten())
         {
            _loc1_ += 10;
         }
         if(hasStatusEffect(StatusEffects.FerroPellis))
         {
            _loc1_ += 20;
         }
         if(_loc2_ > 50)
         {
            _loc1_ += Math.sqrt(_loc2_ - 50);
         }
         return _loc1_;
      }
      
      override public function damagePercent() : Number
      {
         var _loc4_:Number = NaN;
         var _loc1_:Number = 100;
         var _loc2_:Number = this.armorDef;
         _loc1_ -= _loc2_;
         if(_loc1_ < 50)
         {
            _loc1_ = 50;
         }
         if(hasPerk(PerkLib.Masochist) && libStat.core.value >= 40)
         {
            _loc1_ -= 40;
            if(this.armorName == "Scandalous Succubus Clothing")
            {
               _loc1_ -= 40;
               dynStats("lus",Math.round(maxLust() * 0.01));
            }
            dynStats("lus",Math.round(maxLust() * 0.01));
         }
         if(perkv1(IMutationsLib.DrakeBonesIM) >= 2)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.DrakeBonesIM) >= 3)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.DrakeBonesIM) >= 4)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.WhaleFatIM) >= 1)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.WhaleFatIM) >= 2)
         {
            _loc1_ -= 10;
         }
         if(perkv1(IMutationsLib.WhaleFatIM) >= 3)
         {
            _loc1_ -= 20;
         }
         if(perkv1(IMutationsLib.YetiFatIM) >= 1)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.YetiFatIM) >= 2)
         {
            _loc1_ -= 10;
         }
         if(perkv1(IMutationsLib.YetiFatIM) >= 3)
         {
            _loc1_ -= 20;
         }
         if(perkv1(IMutationsLib.FungusTramaIM) >= 1)
         {
            _loc1_ -= 5 * perkv1(IMutationsLib.FungusTramaIM);
         }
         if(perkv1(IMutationsLib.AlphaHowlIM) >= 2)
         {
            _loc4_ = LunaFollower.WerewolfPackMember;
            if(hasMutation(IMutationsLib.HellhoundFireBallsIM))
            {
               _loc4_ += LunaFollower.HellhoundPackMember;
            }
            _loc1_ -= 2 * _loc4_;
         }
         if(perkv1(IMutationsLib.HumanFatIM) >= 3)
         {
            _loc1_ -= 15;
         }
         if(perkv1(IMutationsLib.HumanFatIM) >= 4)
         {
            _loc1_ -= 25;
         }
         if(hasPerk(PerkLib.FenrirSpikedCollar))
         {
            _loc1_ -= 15;
         }
         if(hasPerk(PerkLib.Juggernaut) && tou >= 100 && this.isInHeavyArmor())
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.ImmovableObject) && tou >= 75)
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.AyoArmorProficiency) && tou >= 100 && this.isInAyoArmor())
         {
            if(buff("Ayo Armor").isPresent())
            {
               _loc1_ -= 20;
            }
            else
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.HeavyArmorProficiency) && tou >= 75 && this.isInHeavyArmor())
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.ShieldHarmony) && tou >= 100 && this.isShieldsForShieldBash() && this.shieldName != "nothing" && !hasStatusEffect(StatusEffects.Stunned))
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.KnightlySword) && this.weapon.isSwordType() && this.isShieldsForShieldBash())
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.NakedTruth) && spe >= 75 && lib >= 60 && this.armor.hasTag(ItemConstants.A_REVEALING))
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.FluidBody) && this.meetUnhinderedReq())
         {
            _loc1_ -= 50;
            dynStats("lus",5 * (1 + game.player.newGamePlusMod()));
         }
         if(hasPerk(PerkLib.HaltedVitals))
         {
            if(hasStatusEffect(StatusEffects.AlterBindScroll1))
            {
               _loc1_ -= 40;
            }
            else
            {
               _loc1_ -= 20;
            }
         }
         if(statusEffectv1(StatusEffects.BlackCatBeer) > 0)
         {
            _loc1_ -= 25;
         }
         if(statusEffectv1(StatusEffects.OniRampage) > 0)
         {
            _loc1_ -= 20;
         }
         if(CombatAbilities.EarthStance.isActive())
         {
            _loc1_ -= 30;
         }
         if(statusEffectv1(StatusEffects.AcidDoT) > 0)
         {
            _loc1_ += statusEffectv2(StatusEffects.AcidDoT);
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         if(hasStatusEffect(StatusEffects.TyrantState))
         {
            _loc1_ += 20;
         }
         if(TyrantiaFollower.TyrantiaTrainingSessions >= 25 && lust100 >= 50)
         {
            _loc1_ -= 20;
            if(lust100 >= 51)
            {
               if(lust100 >= 100)
               {
                  _loc1_ -= 50;
               }
               else
               {
                  _loc1_ -= lust100 - 50;
               }
            }
         }
         if(this.headjewelryEffectId == HeadJewelryLib.MODIFIER_PHYS_R)
         {
            _loc1_ -= this.headjewelryEffectMagnitude;
         }
         if(this.necklaceEffectId == NecklaceLib.MODIFIER_PHYS_R)
         {
            _loc1_ -= this.necklaceEffectMagnitude;
         }
         if(this.jewelry1.hasBuff("res_physical") && this.jewelry2.hasBuff("res_physical") && this.jewelry3.hasBuff("res_physical") && this.jewelry4.hasBuff("res_physical") && this.headjewelryEffectId == HeadJewelryLib.MODIFIER_PHYS_R && this.necklaceEffectId == NecklaceLib.MODIFIER_PHYS_R)
         {
            _loc1_ -= 9;
         }
         if(hasStatusEffect(StatusEffects.Defend))
         {
            if(hasPerk(PerkLib.DefenceStance) && tou >= 80)
            {
               if(hasPerk(PerkLib.MasteredDefenceStance) && tou >= 120)
               {
                  if(hasPerk(PerkLib.PerfectDefenceStance) && tou >= 160)
                  {
                     _loc1_ -= 95;
                  }
                  else
                  {
                     _loc1_ -= 70;
                  }
               }
               else
               {
                  _loc1_ -= 50;
               }
            }
            else
            {
               _loc1_ -= 35;
            }
         }
         if(statusEffectv1(StatusEffects.PerfectClarity) > 0)
         {
            if(perkv1(IMutationsLib.DiamondHeartIM) >= 3)
            {
               if(perkv1(IMutationsLib.DiamondHeartIM) >= 4)
               {
                  _loc1_ += 10;
               }
               else
               {
                  _loc1_ += 20;
               }
            }
            else
            {
               _loc1_ += 35;
            }
         }
         var _loc3_:StatusEffectClass = statusEffectByType(StatusEffects.UmasMassage);
         if(Boolean(_loc3_) && _loc3_.value1 == UmasShop.MASSAGE_RELAXATION)
         {
            _loc1_ -= 100 * _loc3_.value2;
         }
         _loc1_ -= resPhysicalStat.value;
         if(hasStatusEffect(StatusEffects.Defend) && hasPerk(PerkLib.PerfectDefenceStance) && tou >= 160 && _loc1_ < 1)
         {
            _loc1_ = 1;
         }
         if(!hasStatusEffect(StatusEffects.Defend) && _loc1_ < 20)
         {
            _loc1_ = 20;
         }
         return _loc1_;
      }
      
      override public function takePhysDamage(param1:Number, param2:Boolean = false, param3:Number = 1, param4:Boolean = false) : Number
      {
         return this.takeDamage(param1,0,param2,param3,param4);
      }
      
      public function reducePhysDamage(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc2_:int = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.Tactician) && CoC.instance.monster.inte >= 50)
         {
            if(CoC.instance.monster.inte <= 100)
            {
               _loc2_ += (CoC.instance.monster.inte - 50) / 5;
            }
            if(CoC.instance.monster.inte > 100)
            {
               _loc2_ += 10;
            }
         }
         if(CoC.instance.monster.hasPerk(PerkLib.VitalShot) && CoC.instance.monster.inte >= 50)
         {
            _loc2_ += 10;
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         if(BelisaFollower.HolyBand1 > 0)
         {
            _loc4_ = param1 * (1 - 0.1 * BelisaFollower.HolyBand1);
            param1 -= _loc4_;
            param1 = Math.round(param1);
         }
         param1 *= this.damagePercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= 1 - 0.05 * (1 + perkv1(IMutationsLib.EctoplasmicEssenceIM));
         }
         if(hasPerk(PerkLib.Ethereal))
         {
            param1 *= 0.5;
         }
         return param1;
      }
      
      public function damagePercentMRes() : Number
      {
         var _loc1_:Number = 1;
         var _loc2_:Number = this.armorMDef;
         if(this.shield == game.shields.PRIDWEN)
         {
            _loc2_ += this.shieldBlock;
         }
         if(hasPerk(PerkLib.EmptyVessel) && soulforce >= Math.round(maxSoulforce() * 0.6))
         {
            if(hasPerk(PerkLib.SpiritualHunger))
            {
               _loc1_ += 6;
            }
            _loc1_ += 3;
         }
         if(hasPerk(PerkLib.GlacialBlockade) && CoC.instance.monster.monsterIsFrostbiten())
         {
            _loc1_ += 10;
         }
         if(_loc2_ > 50)
         {
            _loc1_ += Math.sqrt(_loc2_ - 50);
         }
         if(hasStatusEffect(StatusEffects.FerroPellis))
         {
            _loc1_ = Math.round(_loc1_ * 0.5);
         }
         return _loc1_;
      }
      
      override public function damageMagicalPercent() : Number
      {
         var _loc1_:Number = 100;
         var _loc2_:Number = this.armorMDef;
         _loc1_ -= _loc2_;
         if(_loc1_ < 50)
         {
            _loc1_ = 50;
         }
         if(hasPerk(PerkLib.NakedTruth) && spe >= 75 && lib >= 60 && this.armor.hasTag(ItemConstants.A_REVEALING))
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.TrollResistance))
         {
            _loc1_ -= 15;
         }
         if(perkv1(IMutationsLib.DrakeBloodIM) >= 2)
         {
            _loc1_ -= 5 * (perkv1(IMutationsLib.DrakeBloodIM) - 1);
         }
         if(perkv1(IMutationsLib.DrakeBonesIM) >= 2)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.DrakeBonesIM) >= 3)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.DrakeBonesIM) >= 4)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.MelkieLungIM) >= 1)
         {
            _loc1_ -= 5 * perkv1(IMutationsLib.MelkieLungIM);
         }
         if(perkv1(IMutationsLib.WhaleFatIM) >= 1)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.WhaleFatIM) >= 2)
         {
            _loc1_ -= 10;
         }
         if(perkv1(IMutationsLib.WhaleFatIM) >= 3)
         {
            _loc1_ -= 20;
         }
         if(perkv1(IMutationsLib.YetiFatIM) >= 1)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.YetiFatIM) >= 2)
         {
            _loc1_ -= 10;
         }
         if(perkv1(IMutationsLib.YetiFatIM) >= 3)
         {
            _loc1_ -= 20;
         }
         if(perkv1(IMutationsLib.FungusTramaIM) >= 1)
         {
            _loc1_ -= 5 * perkv1(IMutationsLib.FungusTramaIM);
         }
         if(perkv1(IMutationsLib.FungusTramaIM) >= 3)
         {
            _loc1_ -= 10 * (perkv1(IMutationsLib.FungusTramaIM) - 2);
         }
         if(hasPerk(PerkLib.GreySageWisdom))
         {
            _loc1_ -= 20;
         }
         if(statusEffectv1(StatusEffects.OniRampage) > 0)
         {
            _loc1_ -= 20;
         }
         if(statusEffectv4(StatusEffects.ZenjiZList) == 2)
         {
            _loc1_ -= 10;
         }
         if(hasStatusEffect(StatusEffects.DivineShield))
         {
            _loc1_ -= 40;
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         if(this.weapon == game.weapons.NEXUS)
         {
            _loc1_ -= 20;
         }
         if(hasStatusEffect(StatusEffects.TyrantState) && TyrantiaFollower.TyrantiaTrainingSessions >= 40)
         {
            _loc1_ -= 30;
         }
         if(this.headjewelryEffectId == HeadJewelryLib.MODIFIER_MAGIC_R)
         {
            _loc1_ -= this.headjewelryEffectMagnitude;
         }
         if(this.necklaceEffectId == NecklaceLib.MODIFIER_MAGIC_R)
         {
            _loc1_ -= this.necklaceEffectMagnitude;
         }
         if(this.jewelry1.hasBuff("res_magic") && this.jewelry2.hasBuff("res_magic") && this.jewelry3.hasBuff("res_magic") && this.jewelry4.hasBuff("res_magic") && this.headjewelryEffectId == HeadJewelryLib.MODIFIER_MAGIC_R && this.necklaceEffectId == NecklaceLib.MODIFIER_MAGIC_R)
         {
            _loc1_ -= 6;
         }
         if(hasPerk(PerkLib.Soulless))
         {
            _loc1_ -= 30;
         }
         if(hasStatusEffect(StatusEffects.Defend))
         {
            if(hasPerk(PerkLib.DefenceStance) && tou >= 80)
            {
               if(hasPerk(PerkLib.MasteredDefenceStance) && tou >= 120)
               {
                  if(hasPerk(PerkLib.PerfectDefenceStance) && tou >= 160)
                  {
                     _loc1_ -= 95;
                  }
                  else
                  {
                     _loc1_ -= 70;
                  }
               }
               else
               {
                  _loc1_ -= 50;
               }
            }
            else
            {
               _loc1_ -= 35;
            }
         }
         var _loc3_:StatusEffectClass = statusEffectByType(StatusEffects.UmasMassage);
         if(Boolean(_loc3_) && _loc3_.value1 == UmasShop.MASSAGE_RELAXATION)
         {
            _loc1_ -= 100 * _loc3_.value2;
         }
         _loc1_ -= resMagicStat.value;
         if(hasStatusEffect(StatusEffects.Defend) && hasPerk(PerkLib.PerfectDefenceStance) && tou >= 160 && _loc1_ < 1)
         {
            _loc1_ = 1;
         }
         if(!hasStatusEffect(StatusEffects.Defend) && _loc1_ < 20)
         {
            _loc1_ = 20;
         }
         if(hasStatusEffect(StatusEffects.Pacisci))
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takeMagicDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,4,param2);
      }
      
      public function reduceMagicDamage(param1:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc2_:int = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         if(BelisaFollower.HolyBand7 > 0)
         {
            _loc4_ = param1 * (1 - 0.05 * BelisaFollower.HolyBand7);
            param1 -= _loc4_;
            param1 = Math.round(param1);
         }
         param1 *= this.damageMagicalPercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= this.EctoplasmicEssenceMagicReduction();
         }
         return param1;
      }
      
      override public function damageFirePercent() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = this.damageMagicalPercent();
         if(this.upperGarmentName == "HB shirt")
         {
            _loc1_ -= 10;
         }
         if(this.lowerGarmentName == "HB shorts")
         {
            _loc1_ -= 10;
         }
         if(hasAnyPerk(PerkLib.FromTheFrozenWaste,PerkLib.ColdAffinity,PerkLib.ColdMastery))
         {
            _loc1_ += 100;
         }
         if(hasAnyPerk(PerkLib.FireAffinity,PerkLib.FireShadowAffinity,PerkLib.AffinityIgnis))
         {
            _loc1_ -= 50;
         }
         if(hasPerk(PerkLib.VegetalAffinity))
         {
            _loc1_ += 50;
         }
         if(hasPerk(PerkLib.TrollResistance))
         {
            _loc1_ += 7.5;
         }
         if(hasPerk(PerkLib.DaoistEoDApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ -= 5;
            }
         }
         if(hasPerk(PerkLib.DaoistEoDWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.DaoistEoDElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ -= 15;
            }
         }
         if(hasPerk(PerkLib.DaoistEoDOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ -= 20;
            }
         }
         if(hasPerk(PerkLib.DaoistEoDTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ -= 25;
            }
         }
         if(hasStatusEffect(StatusEffects.ShiraOfTheEastFoodBuff1) && statusEffectv2(StatusEffects.ShiraOfTheEastFoodBuff1) > 0)
         {
            _loc1_ -= statusEffectv2(StatusEffects.ShiraOfTheEastFoodBuff1);
         }
         if(hasStatusEffect(StatusEffects.DaoOfFire) && statusEffectv2(StatusEffects.DaoOfFire) > 3)
         {
            _loc1_ -= 10 * (statusEffectv2(StatusEffects.DaoOfFire) - 3);
         }
         if(this.headjewelryEffectId == HeadJewelryLib.MODIFIER_FIRE_R)
         {
            _loc1_ -= this.headjewelryEffectMagnitude;
         }
         if(this.necklaceEffectId == NecklaceLib.MODIFIER_FIRE_R)
         {
            _loc1_ -= this.necklaceEffectMagnitude;
         }
         if(this.jewelry1.hasBuff("res_fire") && this.jewelry2.hasBuff("res_fire") && this.jewelry3.hasBuff("res_fire") && this.jewelry4.hasBuff("res_fire") && this.headjewelryEffectId == HeadJewelryLib.MODIFIER_FIRE_R && this.necklaceEffectId == NecklaceLib.MODIFIER_FIRE_R)
         {
            _loc1_ -= 15;
         }
         if(perkv1(IMutationsLib.BlazingHeartIM) >= 1)
         {
            _loc1_ -= 40;
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         if(hasStatusEffect(StatusEffects.WinterClaw))
         {
            _loc1_ += 100;
         }
         if(this.isRace(Races.MUMMY))
         {
            _loc1_ += 100;
         }
         _loc1_ -= resFireStat.value;
         if(_loc1_ < 0)
         {
            _loc2_ = _loc1_ * -1;
            _loc3_ = _loc2_;
            if(!hasStatusEffect(StatusEffects.DaoOfFire))
            {
               createStatusEffect(StatusEffects.DaoOfFire,0,0,0,_loc3_);
            }
            else
            {
               changeStatusValue(StatusEffects.DaoOfFire,4,_loc3_);
               if(hasPerk(PerkLib.DaoistEoDApprenticeStage))
               {
                  if(hasPerk(PerkLib.DaoistEoDOverlordStage))
                  {
                     _loc2_ *= 2;
                  }
                  if(hasPerk(PerkLib.DaoistEoDTyrantStage))
                  {
                     _loc2_ *= 1.5;
                  }
                  changeStatusValue(StatusEffects.DaoOfFire,3,_loc2_);
               }
            }
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takeFireDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,5,param2);
      }
      
      public function reduceFireDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         param1 *= this.damageFirePercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= this.EctoplasmicEssenceMagicReduction();
         }
         return param1;
      }
      
      override public function damageIcePercent() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = this.damageMagicalPercent();
         if(this.upperGarmentName == "Fur bikini top")
         {
            _loc1_ -= 10;
         }
         if(this.lowerGarmentName == "Fur loincloth" || this.lowerGarmentName == "Fur panty")
         {
            _loc1_ -= 10;
         }
         if(this.upperGarmentName == "HB shirt")
         {
            _loc1_ -= 10;
         }
         if(this.lowerGarmentName == "HB shorts")
         {
            _loc1_ -= 10;
         }
         if(this.necklaceName == "Blue Winter scarf" || this.necklaceName == "Green Winter scarf" || this.necklaceName == "Purple Winter scarf" || this.necklaceName == "Red Winter scarf" || this.necklaceName == "Yellow Winter scarf")
         {
            _loc1_ -= 20;
         }
         if(hasAnyPerk(PerkLib.FromTheFrozenWaste,PerkLib.ColdAffinity,PerkLib.ColdMastery))
         {
            _loc1_ -= 50;
         }
         if(hasPerk(PerkLib.IcyFlesh))
         {
            _loc1_ -= 40;
         }
         if(hasAnyPerk(PerkLib.FireAffinity,PerkLib.FireShadowAffinity,PerkLib.AffinityIgnis))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.VegetalAffinity))
         {
            _loc1_ += 25;
         }
         if(hasPerk(PerkLib.DaoistEoTApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ -= 5;
            }
         }
         if(hasPerk(PerkLib.DaoistEoTWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.DaoistEoTElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ -= 15;
            }
         }
         if(hasPerk(PerkLib.DaoistEoTOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ -= 20;
            }
         }
         if(hasPerk(PerkLib.DaoistEoTTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ -= 25;
            }
         }
         if(this.headjewelryEffectId == HeadJewelryLib.MODIFIER_ICE_R)
         {
            _loc1_ -= this.headjewelryEffectMagnitude;
         }
         if(this.necklaceEffectId == NecklaceLib.MODIFIER_ICE_R)
         {
            _loc1_ -= this.necklaceEffectMagnitude;
         }
         if(this.jewelry1.hasBuff("res_ice") && this.jewelry2.hasBuff("res_ice") && this.jewelry3.hasBuff("res_ice") && this.jewelry4.hasBuff("res_ice") && this.headjewelryEffectId == HeadJewelryLib.MODIFIER_ICE_R && this.necklaceEffectId == NecklaceLib.MODIFIER_ICE_R)
         {
            _loc1_ -= 15;
         }
         if(hasStatusEffect(StatusEffects.ShiraOfTheEastFoodBuff1) && statusEffectv3(StatusEffects.ShiraOfTheEastFoodBuff1) > 0)
         {
            _loc1_ -= statusEffectv3(StatusEffects.ShiraOfTheEastFoodBuff1);
         }
         if(hasStatusEffect(StatusEffects.BlazingBattleSpirit))
         {
            if(this.isRace(Races.MOUSE,2) && (this.jewelryName == "Infernal Mouse ring" || this.jewelryName2 == "Infernal Mouse ring" || this.jewelryName3 == "Infernal Mouse ring" || this.jewelryName4 == "Infernal Mouse ring"))
            {
               _loc1_ += 90;
            }
            else
            {
               _loc1_ += 100;
            }
         }
         if(hasStatusEffect(StatusEffects.DaoOfIce) && statusEffectv2(StatusEffects.DaoOfIce) > 3)
         {
            _loc1_ -= 10 * (statusEffectv2(StatusEffects.DaoOfIce) - 3);
         }
         if(rearBody.type == RearBody.YETI_FUR)
         {
            _loc1_ -= 20;
         }
         if(perkv1(IMutationsLib.WhaleFatIM) >= 3)
         {
            _loc1_ -= 20;
         }
         if(perkv1(IMutationsLib.BlazingHeartIM) >= 1)
         {
            _loc1_ += 40;
         }
         if(perkv1(IMutationsLib.BlackBloodIM) >= 1)
         {
            _loc1_ -= 10 * perkv1(IMutationsLib.BlackBloodIM);
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         if(hasStatusEffect(StatusEffects.AlterBindScroll3) || this.isRace(Races.MUMMY))
         {
            _loc1_ = 0;
         }
         _loc1_ -= resIceStat.value;
         if(_loc1_ < 0)
         {
            _loc2_ = _loc1_ * -1;
            _loc3_ = _loc2_;
            if(!hasStatusEffect(StatusEffects.DaoOfIce))
            {
               createStatusEffect(StatusEffects.DaoOfIce,0,0,0,_loc3_);
            }
            else
            {
               changeStatusValue(StatusEffects.DaoOfIce,4,_loc3_);
               if(hasPerk(PerkLib.DaoistEoTApprenticeStage))
               {
                  if(hasPerk(PerkLib.DaoistEoTOverlordStage))
                  {
                     _loc2_ *= 2;
                  }
                  if(hasPerk(PerkLib.DaoistEoTTyrantStage))
                  {
                     _loc2_ *= 1.5;
                  }
                  changeStatusValue(StatusEffects.DaoOfIce,3,_loc2_);
               }
            }
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takeIceDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,6,param2);
      }
      
      public function reduceIceDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         param1 *= this.damageIcePercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= this.EctoplasmicEssenceMagicReduction();
         }
         return param1;
      }
      
      override public function damageLightningPercent() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = this.damageMagicalPercent();
         if(this.armorName == "Goblin Technomancer clothes")
         {
            _loc1_ -= 25;
         }
         if(this.upperGarmentName == "Technomancer bra")
         {
            _loc1_ -= 15;
         }
         if(this.lowerGarmentName == "Technomancer panties")
         {
            _loc1_ -= 15;
         }
         if(this.upperGarmentName == "HB shirt")
         {
            _loc1_ -= 10;
         }
         if(this.lowerGarmentName == "HB shorts")
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.LightningAffinity))
         {
            _loc1_ -= 50;
         }
         if(hasPerk(PerkLib.DaoistLoKApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ -= 5;
            }
         }
         if(hasPerk(PerkLib.DaoistLoKWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.DaoistLoKElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ -= 15;
            }
         }
         if(hasPerk(PerkLib.DaoistLoKOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ -= 20;
            }
         }
         if(hasPerk(PerkLib.DaoistJoPTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ -= 25;
            }
         }
         if(perkv1(IMutationsLib.HeartOfTheStormIM) >= 2)
         {
            _loc1_ -= 10;
         }
         if(perkv1(IMutationsLib.HeartOfTheStormIM) >= 3)
         {
            _loc1_ -= 20;
         }
         if(perkv1(IMutationsLib.HeartOfTheStormIM) >= 4)
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.AquaticAffinity) || hasPerk(PerkLib.AffinityUndine))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.DarknessAffinity) || hasPerk(PerkLib.FireShadowAffinity) || hasPerk(PerkLib.Circuit))
         {
            _loc1_ += 100;
         }
         if(this.headjewelryEffectId == HeadJewelryLib.MODIFIER_LIGH_R)
         {
            _loc1_ -= this.headjewelryEffectMagnitude;
         }
         if(this.necklaceEffectId == NecklaceLib.MODIFIER_LIGH_R)
         {
            _loc1_ -= this.necklaceEffectMagnitude;
         }
         if(this.jewelry1.hasBuff("res_lightning") && this.jewelry2.hasBuff("res_lightning") && this.jewelry3.hasBuff("res_lightning") && this.jewelry4.hasBuff("res_lightning") && this.headjewelryEffectId == HeadJewelryLib.MODIFIER_LIGH_R && this.necklaceEffectId == NecklaceLib.MODIFIER_LIGH_R)
         {
            _loc1_ -= 15;
         }
         if(hasStatusEffect(StatusEffects.DaoOfLightning) && statusEffectv2(StatusEffects.DaoOfLightning) > 3)
         {
            _loc1_ -= 10 * (statusEffectv2(StatusEffects.DaoOfLightning) - 3);
         }
         if(hasStatusEffect(StatusEffects.AutomataOverdrive))
         {
            _loc1_ += 100;
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         _loc1_ -= resLightningStat.value;
         if(_loc1_ < 0)
         {
            _loc2_ = _loc1_ * -1;
            _loc3_ = _loc2_;
            if(!hasStatusEffect(StatusEffects.DaoOfLightning))
            {
               createStatusEffect(StatusEffects.DaoOfLightning,0,0,0,_loc3_);
            }
            else
            {
               changeStatusValue(StatusEffects.DaoOfLightning,4,_loc3_);
               if(hasPerk(PerkLib.DaoistLoKApprenticeStage))
               {
                  if(hasPerk(PerkLib.DaoistLoKOverlordStage))
                  {
                     _loc2_ *= 2;
                  }
                  if(hasPerk(PerkLib.DaoistLoKTyrantStage))
                  {
                     _loc2_ *= 1.5;
                  }
                  changeStatusValue(StatusEffects.DaoOfLightning,3,_loc2_);
               }
            }
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takeLightningDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,7,param2);
      }
      
      public function reduceLightningDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         param1 *= this.damageLightningPercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= this.EctoplasmicEssenceMagicReduction();
         }
         return param1;
      }
      
      override public function damageDarknessPercent() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = this.damageMagicalPercent();
         if(this.upperGarmentName == "HB shirt")
         {
            _loc1_ -= 10;
         }
         if(this.lowerGarmentName == "HB shorts")
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.DarknessAffinity) || hasPerk(PerkLib.FireShadowAffinity))
         {
            _loc1_ -= 50;
         }
         if(hasPerk(PerkLib.LightningAffinity))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.DaoistJoPApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ -= 5;
            }
         }
         if(hasPerk(PerkLib.DaoistJoPWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.DaoistJoPElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ -= 15;
            }
         }
         if(hasPerk(PerkLib.DaoistJoPOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ -= 20;
            }
         }
         if(hasPerk(PerkLib.DaoistJoPTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ -= 25;
            }
         }
         if(this.headjewelryEffectId == HeadJewelryLib.MODIFIER_DARK_R)
         {
            _loc1_ -= this.headjewelryEffectMagnitude;
         }
         if(this.necklaceEffectId == NecklaceLib.MODIFIER_DARK_R)
         {
            _loc1_ -= this.necklaceEffectMagnitude;
         }
         if(this.jewelry1.hasBuff("res_darkness") && this.jewelry2.hasBuff("res_darkness") && this.jewelry3.hasBuff("res_darkness") && this.jewelry4.hasBuff("res_darkness") && this.headjewelryEffectId == HeadJewelryLib.MODIFIER_DARK_R && this.necklaceEffectId == NecklaceLib.MODIFIER_DARK_R)
         {
            _loc1_ -= 15;
         }
         if(hasStatusEffect(StatusEffects.DaoOfDarkness) && statusEffectv2(StatusEffects.DaoOfDarkness) > 3)
         {
            _loc1_ -= 10 * (statusEffectv2(StatusEffects.DaoOfDarkness) - 3);
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         _loc1_ -= resDarknessStat.value;
         if(_loc1_ < 0)
         {
            _loc2_ = _loc1_ * -1;
            _loc3_ = _loc2_;
            if(!hasStatusEffect(StatusEffects.DaoOfDarkness))
            {
               createStatusEffect(StatusEffects.DaoOfDarkness,0,0,0,_loc3_);
            }
            else
            {
               changeStatusValue(StatusEffects.DaoOfDarkness,4,_loc3_);
               if(hasPerk(PerkLib.DaoistJoPApprenticeStage))
               {
                  if(hasPerk(PerkLib.DaoistJoPOverlordStage))
                  {
                     _loc2_ *= 2;
                  }
                  if(hasPerk(PerkLib.DaoistJoPTyrantStage))
                  {
                     _loc2_ *= 1.5;
                  }
                  changeStatusValue(StatusEffects.DaoOfDarkness,3,_loc2_);
               }
            }
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takeDarknessDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,8,param2);
      }
      
      public function reduceDarknessDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         param1 *= this.damageDarknessPercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= this.EctoplasmicEssenceMagicReduction();
         }
         return param1;
      }
      
      override public function damagePoisonPercent() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = this.damageMagicalPercent();
         if(hasPerk(PerkLib.PoisonAffinity))
         {
            _loc1_ -= 50;
         }
         if(hasPerk(PerkLib.DaoistDotSApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ -= 5;
            }
         }
         if(hasPerk(PerkLib.DaoistDotSWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.DaoistDotSElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ -= 15;
            }
         }
         if(hasPerk(PerkLib.DaoistDotSOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ -= 20;
            }
         }
         if(hasPerk(PerkLib.DaoistDotSTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ -= 25;
            }
         }
         if(perkv1(IMutationsLib.VenomGlandsIM) >= 2)
         {
            _loc1_ -= 5;
         }
         if(perkv1(IMutationsLib.VenomGlandsIM) >= 3)
         {
            _loc1_ -= 10;
         }
         if(perkv1(IMutationsLib.VenomGlandsIM) >= 4)
         {
            _loc1_ -= 15;
         }
         if(perkv1(IMutationsLib.HumanDigestiveTractIM) >= 4)
         {
            _loc1_ -= 20;
         }
         if(buff("LightBronzeBarMagicDefenseAndPoisonResistanceBuff").isPresent())
         {
            _loc1_ -= 40;
         }
         if(this.headjewelryEffectId == HeadJewelryLib.MODIFIER_POIS_R)
         {
            _loc1_ -= this.headjewelryEffectMagnitude;
         }
         if(this.necklaceEffectId == NecklaceLib.MODIFIER_POIS_R)
         {
            _loc1_ -= this.necklaceEffectMagnitude;
         }
         if(this.jewelry1.hasBuff("res_poison") && this.jewelry2.hasBuff("res_poison") && this.jewelry3.hasBuff("res_poison") && this.jewelry4.hasBuff("res_poison") && this.headjewelryEffectId == HeadJewelryLib.MODIFIER_POIS_R && this.necklaceEffectId == NecklaceLib.MODIFIER_POIS_R)
         {
            _loc1_ -= 15;
         }
         if(hasStatusEffect(StatusEffects.DaoOfPoison) && statusEffectv2(StatusEffects.DaoOfPoison) > 3)
         {
            _loc1_ -= 10 * (statusEffectv2(StatusEffects.DaoOfPoison) - 3);
         }
         if(hasPerk(PerkLib.AscensionSkyPoisonPearlMasteryStageX) && hasKeyItem("Sky Poison Pearl") >= 0)
         {
            _loc1_ -= 10 * perkv1(PerkLib.AscensionSkyPoisonPearlMasteryStageX);
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         if(hasStatusEffect(StatusEffects.AlterBindScroll3))
         {
            _loc1_ = 0;
         }
         _loc1_ -= resPoisonStat.value;
         if(_loc1_ < 0)
         {
            _loc2_ = _loc1_ * -1;
            _loc3_ = _loc2_;
            if(!hasStatusEffect(StatusEffects.DaoOfPoison))
            {
               createStatusEffect(StatusEffects.DaoOfPoison,0,0,0,_loc3_);
            }
            else
            {
               changeStatusValue(StatusEffects.DaoOfPoison,4,_loc3_);
               if(hasPerk(PerkLib.DaoistDotSApprenticeStage))
               {
                  if(hasPerk(PerkLib.DaoistDotSOverlordStage))
                  {
                     _loc2_ *= 2;
                  }
                  if(hasPerk(PerkLib.DaoistDotSTyrantStage))
                  {
                     _loc2_ *= 1.5;
                  }
                  changeStatusValue(StatusEffects.DaoOfPoison,3,_loc2_);
               }
            }
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takePoisonDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,9,param2);
      }
      
      public function reducePoisonDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         param1 *= this.damagePoisonPercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= this.EctoplasmicEssenceMagicReduction();
         }
         return param1;
      }
      
      override public function damageWindPercent() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = this.damageMagicalPercent();
         if(hasAnyPerk(PerkLib.WindAffinity,PerkLib.AffinitySylph))
         {
            _loc1_ -= 50;
         }
         if(hasPerk(PerkLib.DaoistKoGApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ -= 5;
            }
         }
         if(hasPerk(PerkLib.DaoistKoGWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.DaoistKoGElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ -= 15;
            }
         }
         if(hasPerk(PerkLib.DaoistKoGOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ -= 20;
            }
         }
         if(hasPerk(PerkLib.DaoistKoGTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ -= 25;
            }
         }
         if(perkv1(IMutationsLib.HeartOfTheStormIM) >= 2)
         {
            _loc1_ -= 10;
         }
         if(perkv1(IMutationsLib.HeartOfTheStormIM) >= 3)
         {
            _loc1_ -= 20;
         }
         if(perkv1(IMutationsLib.HeartOfTheStormIM) >= 4)
         {
            _loc1_ -= 10;
         }
         if(hasStatusEffect(StatusEffects.DaoOfWind) && statusEffectv2(StatusEffects.DaoOfWind) > 3)
         {
            _loc1_ -= 10 * (statusEffectv2(StatusEffects.DaoOfWind) - 3);
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         _loc1_ -= resWindStat.value;
         if(_loc1_ < 0)
         {
            _loc2_ = _loc1_ * -1;
            _loc3_ = _loc2_;
            if(!hasStatusEffect(StatusEffects.DaoOfWind))
            {
               createStatusEffect(StatusEffects.DaoOfWind,0,0,0,_loc3_);
            }
            else
            {
               changeStatusValue(StatusEffects.DaoOfWind,4,_loc3_);
               if(hasPerk(PerkLib.DaoistKoGApprenticeStage))
               {
                  if(hasPerk(PerkLib.DaoistKoGOverlordStage))
                  {
                     _loc2_ *= 2;
                  }
                  if(hasPerk(PerkLib.DaoistKoGTyrantStage))
                  {
                     _loc2_ *= 1.5;
                  }
                  changeStatusValue(StatusEffects.DaoOfWind,3,_loc2_);
               }
            }
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takeWindDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,10,param2);
      }
      
      public function reduceWindDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         param1 *= this.damageWindPercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= this.EctoplasmicEssenceMagicReduction();
         }
         return param1;
      }
      
      override public function damageWaterPercent() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = this.damageMagicalPercent();
         if(hasAnyPerk(PerkLib.WaterAffinity,PerkLib.AffinityUndine))
         {
            _loc1_ -= 50;
         }
         if(hasPerk(PerkLib.DaoistPotLApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ -= 5;
            }
         }
         if(hasPerk(PerkLib.DaoistPotLWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.DaoistPotLElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ -= 15;
            }
         }
         if(hasPerk(PerkLib.DaoistPotLOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ -= 20;
            }
         }
         if(hasPerk(PerkLib.DaoistPotLTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ -= 25;
            }
         }
         if(hasStatusEffect(StatusEffects.DaoOfWater) && statusEffectv2(StatusEffects.DaoOfWater) > 3)
         {
            _loc1_ -= 10 * (statusEffectv2(StatusEffects.DaoOfWater) - 3);
         }
         if(perkv1(IMutationsLib.WhaleFatIM) >= 3)
         {
            _loc1_ -= 20;
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         _loc1_ -= resWaterStat.value;
         if(_loc1_ < 0)
         {
            _loc2_ = _loc1_ * -1;
            _loc3_ = _loc2_;
            if(!hasStatusEffect(StatusEffects.DaoOfWater))
            {
               createStatusEffect(StatusEffects.DaoOfWater,0,0,0,_loc3_);
            }
            else
            {
               changeStatusValue(StatusEffects.DaoOfWater,4,_loc3_);
               if(hasPerk(PerkLib.DaoistPotLApprenticeStage))
               {
                  if(hasPerk(PerkLib.DaoistPotLOverlordStage))
                  {
                     _loc2_ *= 2;
                  }
                  if(hasPerk(PerkLib.DaoistPotLTyrantStage))
                  {
                     _loc2_ *= 1.5;
                  }
                  changeStatusValue(StatusEffects.DaoOfWater,3,_loc2_);
               }
            }
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takeWaterDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,11,param2);
      }
      
      public function reduceWaterDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         param1 *= this.damageWaterPercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= this.EctoplasmicEssenceMagicReduction();
         }
         return param1;
      }
      
      override public function damageEarthPercent() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = this.damageMagicalPercent();
         if(hasAnyPerk(PerkLib.EarthAffinity,PerkLib.AffinityGnome))
         {
            _loc1_ -= 50;
         }
         if(hasPerk(PerkLib.DaoistMoTApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ -= 5;
            }
         }
         if(hasPerk(PerkLib.DaoistMoTWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.DaoistMoTElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ -= 15;
            }
         }
         if(hasPerk(PerkLib.DaoistMoTOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ -= 20;
            }
         }
         if(hasPerk(PerkLib.DaoistMoTTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ -= 25;
            }
         }
         if(hasStatusEffect(StatusEffects.DaoOfEarth) && statusEffectv2(StatusEffects.DaoOfEarth) > 3)
         {
            _loc1_ -= 10 * (statusEffectv2(StatusEffects.DaoOfEarth) - 3);
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         _loc1_ -= resEarthStat.value;
         if(_loc1_ < 0)
         {
            _loc2_ = _loc1_ * -1;
            _loc3_ = _loc2_;
            if(!hasStatusEffect(StatusEffects.DaoOfEarth))
            {
               createStatusEffect(StatusEffects.DaoOfEarth,0,0,0,_loc3_);
            }
            else
            {
               changeStatusValue(StatusEffects.DaoOfEarth,4,_loc3_);
               if(hasPerk(PerkLib.DaoistMoTApprenticeStage))
               {
                  if(hasPerk(PerkLib.DaoistMoTOverlordStage))
                  {
                     _loc2_ *= 2;
                  }
                  if(hasPerk(PerkLib.DaoistMoTTyrantStage))
                  {
                     _loc2_ *= 1.5;
                  }
                  changeStatusValue(StatusEffects.DaoOfEarth,3,_loc2_);
               }
            }
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takeEarthDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,12,param2);
      }
      
      public function reduceEarthDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         param1 *= this.damageEarthPercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= this.EctoplasmicEssenceMagicReduction();
         }
         return param1;
      }
      
      override public function damageAcidPercent() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = this.damageMagicalPercent();
         if(hasPerk(PerkLib.AcidAffinity))
         {
            _loc1_ -= 50;
         }
         if(hasPerk(PerkLib.Circuit))
         {
            _loc1_ += 100;
         }
         if(hasPerk(PerkLib.DaoistGoHApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ -= 5;
            }
         }
         if(hasPerk(PerkLib.DaoistGoHWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.DaoistGoHElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ -= 15;
            }
         }
         if(hasPerk(PerkLib.DaoistGoHOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ -= 20;
            }
         }
         if(hasPerk(PerkLib.DaoistGoHTyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ -= 25;
            }
         }
         if(hasStatusEffect(StatusEffects.DaoOfAcid) && statusEffectv2(StatusEffects.DaoOfAcid) > 3)
         {
            _loc1_ -= 10 * (statusEffectv2(StatusEffects.DaoOfAcid) - 3);
         }
         if(perkv1(IMutationsLib.SlimeFluidIM) >= 2)
         {
            _loc1_ -= 50;
            if(perkv1(IMutationsLib.SlimeFluidIM) >= 3)
            {
               _loc1_ -= 25;
            }
            if(perkv1(IMutationsLib.SlimeFluidIM) >= 4)
            {
               _loc1_ -= 25;
            }
         }
         if(CoC.instance.monster.statusEffectv1(StatusEffects.EnemyLoweredDamageH) > 0)
         {
            _loc1_ -= CoC.instance.monster.statusEffectv2(StatusEffects.EnemyLoweredDamageH);
         }
         _loc1_ -= resAcidStat.value;
         if(_loc1_ < 0)
         {
            _loc2_ = _loc1_ * -1;
            _loc3_ = _loc2_;
            if(!hasStatusEffect(StatusEffects.DaoOfAcid))
            {
               createStatusEffect(StatusEffects.DaoOfAcid,0,0,0,_loc3_);
            }
            else
            {
               changeStatusValue(StatusEffects.DaoOfAcid,4,_loc3_);
               if(hasPerk(PerkLib.DaoistGoHApprenticeStage))
               {
                  if(hasPerk(PerkLib.DaoistGoHOverlordStage))
                  {
                     _loc2_ *= 2;
                  }
                  if(hasPerk(PerkLib.DaoistGoHTyrantStage))
                  {
                     _loc2_ *= 1.5;
                  }
                  changeStatusValue(StatusEffects.DaoOfAcid,3,_loc2_);
               }
            }
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takeAcidDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,13,param2);
      }
      
      public function reduceAcidDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         if(hasStatusEffect(StatusEffects.Shielding))
         {
            param1 -= 30;
            if(param1 < 1)
            {
               param1 = 1;
            }
         }
         if(hasPerk(PerkLib.BouncyBody) && param1 > maxHP() * 0.5)
         {
            _loc3_ = param1 * this.bouncybodyDR();
            param1 -= _loc3_;
            param1 = Math.round(param1);
         }
         if(perkv1(IMutationsLib.SlimeMetabolismIM) >= 2)
         {
            param1 = Math.round(param1 * 0.5);
         }
         param1 *= this.damageAcidPercent() / 100;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 1)
         {
            param1 *= this.EctoplasmicEssenceMagicReduction();
         }
         return param1;
      }
      
      override public function damagePsychicPercent() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = 100;
         if(perkv1(IMutationsLib.MyconidCollectiveConsciousnessIM) >= 2)
         {
            _loc1_ -= 25 * (perkv1(IMutationsLib.MyconidCollectiveConsciousnessIM) - 1);
         }
         if(hasPerk(PerkLib.HeartforceHEApprenticeStage))
         {
            if(hasPerk(PerkLib.SoulApprentice))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulPersonage))
            {
               _loc1_ -= 5;
            }
            if(hasPerk(PerkLib.SoulWarrior))
            {
               _loc1_ -= 5;
            }
         }
         if(hasPerk(PerkLib.HeartforceHEWarriorStage))
         {
            if(hasPerk(PerkLib.SoulSprite))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulScholar))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.SoulGrandmaster))
            {
               _loc1_ -= 10;
            }
         }
         if(hasPerk(PerkLib.HeartforceHEElderStage))
         {
            if(hasPerk(PerkLib.SoulElder))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulExalt))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.SoulOverlord))
            {
               _loc1_ -= 15;
            }
         }
         if(hasPerk(PerkLib.HeartforceHEOverlordStage))
         {
            if(hasPerk(PerkLib.SoulTyrant))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulKing))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.SoulEmperor))
            {
               _loc1_ -= 20;
            }
         }
         if(hasPerk(PerkLib.HeartforceHETyrantStage))
         {
            if(hasPerk(PerkLib.SoulAncestor))
            {
               _loc1_ -= 25;
            }
         }
         if(hasPerk(PerkLib.DenseProtagonist))
         {
            _loc1_ -= 5;
            if(hasPerk(PerkLib.GreaterDesensitization))
            {
               _loc1_ -= 10;
            }
            if(hasPerk(PerkLib.EpicDesensitization))
            {
               _loc1_ -= 15;
            }
            if(hasPerk(PerkLib.LegendaryDesensitization))
            {
               _loc1_ -= 20;
            }
            if(hasPerk(PerkLib.MythicalDesensitization))
            {
               _loc1_ -= 25;
            }
         }
         if(hasPerk(PerkLib.PsychicShield) && buff("PsychoBarrier").isPresent())
         {
            _loc1_ -= 40;
            if(hasPerk(PerkLib.SuperiorPsychicShield))
            {
               _loc1_ -= 80;
            }
         }
         if(_loc1_ < 0)
         {
            _loc2_ = _loc1_ * -1;
            _loc3_ = _loc2_;
            if(!hasStatusEffect(StatusEffects.DaoOfIllusions))
            {
               createStatusEffect(StatusEffects.DaoOfIllusions,0,0,0,_loc3_);
            }
            else
            {
               changeStatusValue(StatusEffects.DaoOfIllusions,4,_loc3_);
               if(hasPerk(PerkLib.HeartforceHEApprenticeStage))
               {
                  if(hasPerk(PerkLib.HeartforceHEOverlordStage))
                  {
                     _loc2_ *= 2;
                  }
                  if(hasPerk(PerkLib.HeartforceHETyrantStage))
                  {
                     _loc2_ *= 1.5;
                  }
                  changeStatusValue(StatusEffects.DaoOfIllusions,3,_loc2_);
               }
            }
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takePsychicDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,14,param2);
      }
      
      public function reducePsychicDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         return param1 * (this.damagePsychicPercent() / 100);
      }
      
      override public function damageTruePercent() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 100;
         if(_loc1_ < 0)
         {
            _loc1_ = 0;
         }
         return _loc1_;
      }
      
      override public function takeTrueDamage(param1:Number, param2:Boolean = false) : Number
      {
         return this.takeDamage(param1,15,param2);
      }
      
      public function reduceTrueDamage(param1:Number) : Number
      {
         var _loc2_:int = 0;
         _loc2_ = 5;
         if(CoC.instance.monster.hasPerk(PerkLib.MagiculesTheory) && CoC.instance.monster.wis >= 50)
         {
            if(CoC.instance.monster.wis <= 100)
            {
               _loc2_ += (CoC.instance.monster.wis - 50) / 5;
            }
            if(CoC.instance.monster.wis > 100)
            {
               _loc2_ += 10;
            }
         }
         if(rand(100) < _loc2_)
         {
            param1 *= 1.75;
            flags[kFLAGS.ENEMY_CRITICAL] = 1;
         }
         return param1 * (this.damageTruePercent() / 100);
      }
      
      private function EctoplasmicEssenceMagicReduction() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 1.4;
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 2)
         {
            _loc1_ -= 0.2;
         }
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 3)
         {
            _loc1_ -= 0.1;
         }
         if(perkv1(IMutationsLib.EctoplasmicEssenceIM) >= 4)
         {
            _loc1_ -= 0.1;
         }
         return _loc1_;
      }
      
      override public function getEvasionChance() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc1_ = 0;
         if(tallness < 48 && isBiped() && !isFlying())
         {
            _loc2_ = 0;
            if(hasKeyItem("Spring Boots") >= 0)
            {
               _loc2_ = 10;
            }
            else if(hasKeyItem("Rocket Boots") >= 0)
            {
               _loc2_ = 20;
            }
            else if(hasKeyItem("Nitro Boots") >= 0)
            {
               _loc2_ = 30;
            }
            _loc1_ += _loc2_;
         }
         if(hasPerk(PerkLib.Misdirection) && this.armor.hasTag(ItemConstants.A_AGILE))
         {
            _loc1_ += 10;
         }
         if(hasPerk(PerkLib.Unhindered) && this.armor.hasTag(ItemConstants.A_AGILE))
         {
            _loc1_ += 10;
         }
         if(CombatAbilities.HurricaneDance.isActive())
         {
            _loc1_ += 25;
         }
         if(hasStatusEffect(StatusEffects.Gallop))
         {
            if(perkv1(IMutationsLib.EquineMuscleIM) >= 4)
            {
               _loc1_ += 10;
            }
            _loc1_ += 10;
         }
         if(this.isRace(Races.FAIRY))
         {
            _loc3_ = 30;
            if(hasStatusEffect(StatusEffects.Minimise))
            {
               _loc3_ += 50;
            }
            _loc1_ += _loc3_;
         }
         if(this.isRace(Races.CHESHIRE))
         {
            _loc4_ = 30;
            if(hasStatusEffect(StatusEffects.EverywhereAndNowhere))
            {
               _loc4_ += 50;
            }
            _loc1_ += _loc4_;
         }
         if(this.isRace(Races.DISPLACERBEAST))
         {
            _loc5_ = 30;
            if(hasStatusEffect(StatusEffects.Displacement))
            {
               _loc5_ += 50;
            }
            _loc1_ += _loc5_;
         }
         if(this.isRace(Races.DRACULA))
         {
            _loc6_ = 30;
            if(hasStatusEffect(StatusEffects.ShadowTeleport))
            {
               _loc6_ += 50;
            }
            _loc1_ += _loc6_;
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
         return flags[kFLAGS.IN_COMBAT_USE_PLAYER_WAITED_FLAG] == 1 && flags[kFLAGS.WAIT_STAND_STILL] == 1;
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
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         if(this.canAutoHit())
         {
            return null;
         }
         if(!param4)
         {
            param4 = [];
         }
         if(param1 && game.monster.hasStatusEffect(StatusEffects.Blind) && rand(100) < 66)
         {
            _loc5_ = EVASION_BLIND;
         }
         if(Boolean(param1) && Boolean(game.monster) && param2 == int.MIN_VALUE)
         {
            param2 = game.monster.spe;
         }
         if(tallness < 48 && isBiped() && !isFlying())
         {
            _loc6_ = 0;
            if(hasKeyItem("Spring Boots") >= 0)
            {
               _loc6_ = 10;
            }
            else if(hasKeyItem("Rocket Boots") >= 0)
            {
               _loc6_ = 20;
            }
            else if(hasKeyItem("Nitro Boots") >= 0)
            {
               _loc6_ = 30;
            }
            if(_loc6_ > 0)
            {
               param4.push([_loc6_,EVASION_EVADE]);
            }
         }
         if(hasPerk(PerkLib.Misdirection) && this.armor.hasTag(ItemConstants.A_AGILE))
         {
            param4.push([10,EVASION_MISDIRECTION]);
         }
         if(hasPerk(PerkLib.Unhindered) && this.armor.hasTag(ItemConstants.A_AGILE))
         {
            param4.push([10,EVASION_UNHINDERED]);
         }
         if(CombatAbilities.HurricaneDance.isActive())
         {
            param4.push([25,EVASION_HURRICANE_DANCE]);
         }
         if(this.isRace(Races.FAIRY))
         {
            _loc7_ = 30;
            if(hasStatusEffect(StatusEffects.Minimise))
            {
               _loc7_ += 50;
            }
            param4.push([_loc7_,EVASION_MINIMISE]);
         }
         if(this.isRace(Races.CHESHIRE))
         {
            _loc8_ = 30;
            if(hasStatusEffect(StatusEffects.EverywhereAndNowhere))
            {
               _loc8_ += 50;
            }
            param4.push([_loc8_,EVASION_PHASING]);
         }
         if(this.isRace(Races.DISPLACERBEAST))
         {
            _loc9_ = 30;
            if(hasStatusEffect(StatusEffects.Displacement))
            {
               _loc9_ += 50;
            }
            param4.push([_loc9_,EVASION_DISPLACING]);
         }
         if(this.isRace(Races.DRACULA))
         {
            _loc10_ = 30;
            if(hasStatusEffect(StatusEffects.ShadowTeleport))
            {
               _loc10_ += 50;
            }
            param4.push([_loc10_,EVASION_PHASING]);
         }
         if(!_loc5_)
         {
            _loc5_ = super.getEvasionReason(param1,param2,param3,param4);
         }
         return _loc5_;
      }
      
      public function evadeRetaliate() : void
      {
         if(this.necklace == game.necklaces.CATBELL && this.isAnyRaceCached(Races.CatlikeRaces))
         {
            CombatAbilities.Tease.perform(true,true,false,true);
         }
      }
      
      public function eyesOfTheHunterAdeptBoost() : Boolean
      {
         return CoC.instance.monster.hasPerk(PerkLib.EnemyHugeType) || CoC.instance.monster.hasPerk(PerkLib.EnemyGroupType) || CoC.instance.monster.hasPerk(PerkLib.EnemyBeastOrAnimalMorphType) || CoC.instance.monster.hasPerk(PerkLib.EnemyConstructType) || CoC.instance.monster.hasPerk(PerkLib.EnemyFeralType) || CoC.instance.monster.hasPerk(PerkLib.EnemyGooType) || CoC.instance.monster.hasPerk(PerkLib.EnemyTrueDemon) || CoC.instance.monster.hasPerk(PerkLib.EnemyTrueAngel) || CoC.instance.monster.hasPerk(PerkLib.EnemyEliteType);
      }
      
      public function eyesOfTheHunterExpertBoost() : Boolean
      {
         return CoC.instance.monster.hasPerk(PerkLib.EnemyGigantType) || CoC.instance.monster.hasPerk(PerkLib.EnemyLargeGroupType) || CoC.instance.monster.hasPerk(PerkLib.EnemyElementalType) || CoC.instance.monster.hasPerk(PerkLib.EnemyGhostType) || CoC.instance.monster.hasPerk(PerkLib.EnemyPlantType) || CoC.instance.monster.hasPerk(PerkLib.EnemyChampionType) || CoC.instance.monster.hasPerk(PerkLib.FireVulnerability) || CoC.instance.monster.hasPerk(PerkLib.IceVulnerability) || CoC.instance.monster.hasPerk(PerkLib.LightningVulnerability) || CoC.instance.monster.hasPerk(PerkLib.DarknessVulnerability);
      }
      
      public function eyesOfTheHunterMasterBoost() : Boolean
      {
         return CoC.instance.monster.hasPerk(PerkLib.EnemyColossalType) || CoC.instance.monster.hasPerk(PerkLib.EnemyFleshConstructType) || CoC.instance.monster.hasPerk(PerkLib.FireNature) || CoC.instance.monster.hasPerk(PerkLib.IceNature) || CoC.instance.monster.hasPerk(PerkLib.LightningNature) || CoC.instance.monster.hasPerk(PerkLib.DarknessNature);
      }
      
      public function eyesOfTheHunterGrandMasterBoost() : Boolean
      {
         return CoC.instance.monster.hasPerk(PerkLib.EnemyGodType) || CoC.instance.monster.hasPerk(PerkLib.EnemyBossType);
      }
      
      public function minionOrHenchmanBasedInvulnerabilityFrame() : Boolean
      {
         return statusEffectv3(StatusEffects.CombatFollowerZenji) == 1 || statusEffectv3(StatusEffects.CombatFollowerZenji) == 3 || statusEffectv4(StatusEffects.CombatFollowerAyane) == 2 || flags[kFLAGS.TAMED_MONSTER_PROTECTING] > 0;
      }
      
      public function minionOrHenchmanBasedInvulnerabilityFrameTexts() : void
      {
         if(statusEffectv3(StatusEffects.CombatFollowerZenji) == 1 || statusEffectv3(StatusEffects.CombatFollowerZenji) == 3)
         {
            this.outputText(" Zenji grits his teeth as he shields you, enduring several strikes from your opponent.");
            addStatusValue(StatusEffects.CombatFollowerZenji,3,1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerAyane) == 2)
         {
            this.outputText(" Ayane is defending you, parrying [themonster]’s attack with her weapon.");
            addStatusValue(StatusEffects.CombatFollowerAyane,4,-1);
         }
         if(flags[kFLAGS.TAMED_MONSTER_PROTECTING] > 0)
         {
            this.outputText(" ");
            if(flags[kFLAGS.TAMED_MONSTER_PROTECTING] == 1)
            {
               this.outputText("" + flags[kFLAGS.TAMED_01_NAME] + "");
               addStatusValue(StatusEffects.TamedMonster01,2,100);
            }
            if(flags[kFLAGS.TAMED_MONSTER_PROTECTING] == 2)
            {
               this.outputText("" + flags[kFLAGS.TAMED_02_NAME] + "");
               addStatusValue(StatusEffects.TamedMonster02,2,100);
            }
            if(flags[kFLAGS.TAMED_MONSTER_PROTECTING] == 3)
            {
               this.outputText("" + flags[kFLAGS.TAMED_03_NAME] + "");
               addStatusValue(StatusEffects.TamedMonster03,2,100);
            }
            if(flags[kFLAGS.TAMED_MONSTER_PROTECTING] == 4)
            {
               this.outputText("" + flags[kFLAGS.TAMED_04_NAME] + "");
               addStatusValue(StatusEffects.TamedMonster04,2,100);
            }
            this.outputText(" shields you, enduring several strikes from your opponent.");
            flags[kFLAGS.TAMED_MONSTER_PROTECTING] = 0;
         }
      }
      
      public function lizarnRaceTier() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 2;
         if(this.isRace(Races.MOUSE,2))
         {
            _loc1_ += 1;
         }
         if(this.isRace(Races.MOUSE,3))
         {
            _loc1_ += 1;
         }
         return _loc1_;
      }
      
      public function bodyType() : String
      {
         var _loc1_:String = null;
         _loc1_ = "";
         if(thickness < 10)
         {
            if(tone > 150)
            {
               _loc1_ += "a lithe body covered in highly visible muscles";
            }
            else if(tone > 100)
            {
               _loc1_ += "a lithe body covered in highly visible muscles";
            }
            else if(tone > 90)
            {
               _loc1_ += "a lithe body covered in highly visible muscles";
            }
            else if(tone > 75)
            {
               _loc1_ += "an incredibly thin, well-muscled frame";
            }
            else if(tone > 50)
            {
               _loc1_ += "a very thin body that has a good bit of muscle definition";
            }
            else if(tone > 25)
            {
               _loc1_ += "a lithe body and only a little bit of muscle definition";
            }
            else
            {
               _loc1_ += "a waif-thin body, and soft, forgiving flesh";
            }
         }
         else if(thickness < 25)
         {
            if(tone > 150)
            {
               _loc1_ += "a thin body and incredible muscle definition";
            }
            else if(tone > 100)
            {
               _loc1_ += "a thin body and incredible muscle definition";
            }
            else if(tone > 90)
            {
               _loc1_ += "a thin body and incredible muscle definition";
            }
            else if(tone > 75)
            {
               _loc1_ += "a narrow frame that shows off your muscles";
            }
            else if(tone > 50)
            {
               _loc1_ += "a somewhat lithe body and a fair amount of definition";
            }
            else if(tone > 25)
            {
               _loc1_ += "a narrow, soft body that still manages to show off a few muscles";
            }
            else
            {
               _loc1_ += "a thin, soft body";
            }
         }
         else if(thickness < 40)
         {
            if(tone > 150)
            {
               _loc1_ += "a fit, somewhat thin body and rippling muscles all over";
            }
            else if(tone > 100)
            {
               _loc1_ += "a fit, somewhat thin body and rippling muscles all over";
            }
            else if(tone > 90)
            {
               _loc1_ += "a fit, somewhat thin body and rippling muscles all over";
            }
            else if(tone > 75)
            {
               _loc1_ += "a thinner-than-average frame and great muscle definition";
            }
            else if(tone > 50)
            {
               _loc1_ += "a somewhat narrow body and a decent amount of visible muscle";
            }
            else if(tone > 25)
            {
               _loc1_ += "a moderately thin body, soft curves, and only a little bit of muscle";
            }
            else
            {
               _loc1_ += "a fairly thin form and soft, cuddle-able flesh";
            }
         }
         else if(thickness < 60)
         {
            if(tone > 150)
            {
               _loc1_ += "average thickness and a bevy of perfectly defined muscles";
            }
            else if(tone > 100)
            {
               _loc1_ += "average thickness and a bevy of perfectly defined muscles";
            }
            else if(tone > 90)
            {
               _loc1_ += "average thickness and a bevy of perfectly defined muscles";
            }
            else if(tone > 75)
            {
               _loc1_ += "an average-sized frame and great musculature";
            }
            else if(tone > 50)
            {
               _loc1_ += "a normal waistline and decently visible muscles";
            }
            else if(tone > 25)
            {
               _loc1_ += "an average body and soft, unremarkable flesh";
            }
            else
            {
               _loc1_ += "an average frame and soft, untoned flesh with a tendency for jiggle";
            }
         }
         else if(thickness < 75)
         {
            if(tone > 150)
            {
               _loc1_ += "a somewhat thick body that\'s covered in slabs of muscle";
            }
            else if(tone > 100)
            {
               _loc1_ += "a somewhat thick body that\'s covered in slabs of muscle";
            }
            else if(tone > 90)
            {
               _loc1_ += "a somewhat thick body that\'s covered in slabs of muscle";
            }
            else if(tone > 75)
            {
               _loc1_ += "a body that\'s a little bit wide and has some highly-visible muscles";
            }
            else if(tone > 50)
            {
               _loc1_ += "a solid build that displays a decent amount of muscle";
            }
            else if(tone > 25)
            {
               _loc1_ += "a slightly wide frame that displays your curves and has hints of muscle underneath";
            }
            else
            {
               _loc1_ += "a soft, plush body with plenty of jiggle";
            }
         }
         else if(thickness < 90)
         {
            if(tone > 150)
            {
               _loc1_ += "a thickset frame that gives you the appearance of a wall of muscle";
            }
            else if(tone > 100)
            {
               _loc1_ += "a thickset frame that gives you the appearance of a wall of muscle";
            }
            else if(tone > 90)
            {
               _loc1_ += "a thickset frame that gives you the appearance of a wall of muscle";
            }
            else if(tone > 75)
            {
               _loc1_ += "a burly form and plenty of muscle definition";
            }
            else if(tone > 50)
            {
               _loc1_ += "a solid, thick frame and a decent amount of muscles";
            }
            else if(tone > 25)
            {
               _loc1_ += "a wide-set body, some soft, forgiving flesh, and a hint of muscle underneath it";
            }
            else
            {
               _loc1_ += "a wide, cushiony body";
               if(gender >= 2 || biggestTitSize() > 3 || hips.type > 7 || butt.type > 7)
               {
                  _loc1_ += " and plenty of jiggle on your curves";
               }
            }
         }
         else if(tone > 150)
         {
            _loc1_ += "an extremely thickset frame and so much muscle others would find you harder to move than a huge boulder";
         }
         else if(tone > 100)
         {
            _loc1_ += "an extremely thickset frame and so much muscle others would find you harder to move than a huge boulder";
         }
         else if(tone > 90)
         {
            _loc1_ += "an extremely thickset frame and so much muscle others would find you harder to move than a huge boulder";
         }
         else if(tone > 75)
         {
            _loc1_ += "a very wide body and enough muscle to make you look like a tank";
         }
         else if(tone > 50)
         {
            _loc1_ += "an extremely substantial frame packing a decent amount of muscle";
         }
         else if(tone > 25)
         {
            _loc1_ += "a very wide body";
            if(gender >= 2 || biggestTitSize() > 4 || hips.type > 10 || butt.type > 10)
            {
               _loc1_ += ", lots of curvy jiggles,";
            }
            _loc1_ += " and hints of muscle underneath";
         }
         else
         {
            _loc1_ += "a thick";
            if(gender >= 2 || biggestTitSize() > 4 || hips.type > 10 || butt.type > 10)
            {
               _loc1_ += ", voluptuous";
            }
            _loc1_ += " body and plush, ";
            if(gender >= 2 || biggestTitSize() > 4 || hips.type > 10 || butt.type > 10)
            {
               _loc1_ += " jiggly curves";
            }
            else
            {
               _loc1_ += " soft flesh";
            }
         }
         return _loc1_;
      }
      
      public function campDevelopmentStage() : String
      {
         var _loc1_:String = null;
         if(hasStatusEffect(StatusEffects.AdvancingCamp))
         {
            _loc1_ = "hamlet";
         }
         else
         {
            _loc1_ = "camp";
         }
         return _loc1_;
      }
      
      public function bodyData() : BodyData
      {
         return new BodyData(this);
      }
      
      public function needToUpdateRacialCache() : Boolean
      {
         return !(this.bodyDataChaced && this.bodyDataChaced.equals(this.bodyData()));
      }
      
      public function updateRacialCache() : void
      {
         var _loc1_:Race = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         this.bodyDataChaced = this.bodyData();
         for each(_loc1_ in Races.AllEnabledRaces)
         {
            _loc2_ = _loc1_.totalScore(this.bodyDataChaced);
            _loc3_ = _loc1_.getTierNumber(this.bodyDataChaced,_loc2_);
            this.racialScores[_loc1_.id] = [_loc1_,_loc2_,_loc3_];
         }
      }
      
      public function updateRacialCacheIfNeeded() : void
      {
         if(this.needToUpdateRacialCache())
         {
            this.updateRacialCache();
         }
      }
      
      public function racialScoreCached(param1:Race) : int
      {
         var _loc2_:Array = null;
         _loc2_ = this.racialScores[param1.id];
         return _loc2_ ? int(_loc2_[1]) : 0;
      }
      
      public function racialTierCached(param1:Race) : int
      {
         var _loc2_:Array = null;
         _loc2_ = this.racialScores[param1.id];
         return _loc2_ ? int(_loc2_[2]) : 0;
      }
      
      public function isRaceCached(param1:Race, param2:int = 1) : Boolean
      {
         return this.racialTierCached(param1) >= param2;
      }
      
      public function isRaceSpecificTier(param1:Race, param2:int = 1) : Boolean
      {
         return this.racialTierCached(param1) == param2;
      }
      
      public function raceObject(param1:Boolean = false) : Race
      {
         var scores:Array = null;
         var useCache:Boolean = param1;
         if(!useCache)
         {
            this.updateRacialCacheIfNeeded();
         }
         scores = this.racialScores.slice();
         scores[Races.HUMAN.id][1] = 1;
         scores[Races.HUMAN.id][2] = 1;
         scores = scores.filter(varargify(function(param1:Array):Boolean
         {
            return Boolean(param1) && param1[2] > 0;
         }));
         scores.sortOn("1",Array.NUMERIC | Array.DESCENDING);
         return scores[0][0];
      }
      
      public function race() : String
      {
         var _loc1_:Race = null;
         var _loc2_:Number = NaN;
         this.updateRacialCache();
         if(this.grandchimeraScore(true) >= 3)
         {
            return "grand chimera";
         }
         if(this.chimeraScore(true) >= 3)
         {
            return "chimera";
         }
         _loc1_ = this.raceObject(true);
         _loc2_ = this.racialScoreCached(_loc1_);
         return _loc1_.nameFor(this.bodyData(),_loc2_);
      }
      
      public function humanScore() : Number
      {
         return this.racialScore(Races.HUMAN);
      }
      
      public function isPureHuman() : Boolean
      {
         return this.humanScore() >= HumanRace.maxScore;
      }
      
      public function racialScore(param1:Race, param2:Boolean = true) : int
      {
         return param1.totalScore(this.bodyData(),param2);
      }
      
      public function racialTier(param1:Race, param2:Boolean = true) : int
      {
         return param1.getTierNumber(this.bodyData(),-1,param2);
      }
      
      public function racialTierObject(param1:Race) : RaceTier
      {
         return param1.getTier(this.bodyData());
      }
      
      public function isRace(param1:Race, param2:int = 1, param3:Boolean = true) : Boolean
      {
         return this.racialTier(param1,param3) >= param2;
      }
      
      public function isAnyRace(... rest) : Boolean
      {
         var _loc2_:Race = null;
         if(rest.length == 1 && rest[0] is Array)
         {
            rest = flatten(rest);
         }
         for each(_loc2_ in rest)
         {
            if(this.isRace(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function isAnyRaceCached(... rest) : Boolean
      {
         var _loc2_:Race = null;
         if(rest.length == 1 && rest[0] is Array)
         {
            rest = flatten(rest);
         }
         for each(_loc2_ in rest)
         {
            if(this.isRaceCached(_loc2_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function racialParagonSelectedRace() : Race
      {
         return Race.byId(flags[kFLAGS.APEX_SELECTED_RACE]);
      }
      
      public function internalChimeraRating() : Number
      {
         var _loc1_:Number = NaN;
         Begin("Player","racialScore","internalChimeraRating");
         _loc1_ = 0;
         if(this.internalChimeraScore() > 0)
         {
            _loc1_ += this.internalChimeraScore();
         }
         if(hasPerk(PerkLib.ChimericalBodyInitialStage))
         {
            _loc1_ -= 2;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiBasicStage))
         {
            _loc1_ -= 3;
         }
         if(hasPerk(PerkLib.ChimericalBodyBasicStage))
         {
            _loc1_ -= 4;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiImprovedStage))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.ChimericalBodyImprovedStage))
         {
            _loc1_ -= 6;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiAdvancedStage))
         {
            _loc1_ -= 7;
         }
         if(hasPerk(PerkLib.ChimericalBodyAdvancedStage))
         {
            _loc1_ -= 8;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiSuperiorStage))
         {
            _loc1_ -= 9;
         }
         if(hasPerk(PerkLib.ChimericalBodySuperiorStage))
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiPeerlessStage))
         {
            _loc1_ -= 11;
         }
         if(hasPerk(PerkLib.ChimericalBodyPeerlessStage))
         {
            _loc1_ -= 12;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiEpicStage))
         {
            _loc1_ -= 13;
         }
         if(hasPerk(PerkLib.ChimericalBodyEpicStage))
         {
            _loc1_ -= 14;
         }
         if(hasPerk(PerkLib.ChimericalBodyUltimateStage))
         {
            _loc1_ -= 20;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiImprovedStageEx))
         {
            _loc1_ -= 18;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiSuperiorStageEx))
         {
            _loc1_ -= 56;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiEpicStageEx))
         {
            _loc1_ -= 118;
         }
         if(hasPerk(PerkLib.HumanSupremacyInitial))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.HumanSupremacyBasic))
         {
            _loc1_ -= 5;
         }
         if(hasPerk(PerkLib.HumanSupremacyImproved))
         {
            _loc1_ -= 10;
         }
         if(hasPerk(PerkLib.HumanSupremacyAdvanced))
         {
            _loc1_--;
         }
         if(hasPerk(PerkLib.HumanSupremacySuperior))
         {
            _loc1_ -= 15;
         }
         if(hasPerk(PerkLib.HumanSupremacyPeerless))
         {
            _loc1_ -= 15;
         }
         if(perkv1(IMutationsLib.HumanFatIM) >= 4)
         {
            _loc1_ -= 3;
         }
         if(this.jewelryName == "Ezekiel\'s Signet")
         {
            _loc1_--;
         }
         if(this.jewelryName2 == "Ezekiel\'s Signet")
         {
            _loc1_--;
         }
         if(this.jewelryName3 == "Ezekiel\'s Signet")
         {
            _loc1_--;
         }
         if(this.jewelryName4 == "Ezekiel\'s Signet")
         {
            _loc1_--;
         }
         if(this.headjewelryName == "Ezekiel\'s Crown")
         {
            _loc1_ -= 4;
         }
         if(this.necklaceName == "Ezekiel\'s Necklace")
         {
            _loc1_ -= 5;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 0)
         {
            _loc1_ -= 10;
         }
         if(flags[kFLAGS.PRIMARY_DIFFICULTY] == 1)
         {
            _loc1_ -= 5;
         }
         if(_loc1_ < 0 || flags[kFLAGS.EASY_MODE_ENABLE_FLAG] == 1)
         {
            _loc1_ = 0;
         }
         End("Player","racialScore");
         return _loc1_;
      }
      
      public function internalChimeraScore() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Array = null;
         var _loc3_:IMutationPerkType = null;
         Begin("Player","racialScore","internalChimeraScore");
         _loc1_ = 0;
         _loc2_ = IMutationsLib.mutationsArray("");
         for each(_loc3_ in _loc2_)
         {
            if(hasMutation(_loc3_))
            {
               _loc1_ += perkv1(_loc3_);
            }
         }
         End("Player","racialScore");
         return _loc1_;
      }
      
      public function internalHumanScore() : Number
      {
         var _loc1_:Number = NaN;
         Begin("Player","racialScore","internalHumanScore");
         _loc1_ = 0;
         if(hasMutation(IMutationsLib.HumanAdrenalGlandsIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanAdrenalGlandsIM);
         }
         if(hasMutation(IMutationsLib.HumanBloodstreamIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanBloodstreamIM);
         }
         if(hasMutation(IMutationsLib.HumanBonesIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanBonesIM);
         }
         if(hasMutation(IMutationsLib.HumanDigestiveTractIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanDigestiveTractIM);
         }
         if(hasMutation(IMutationsLib.HumanEyesIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanEyesIM);
         }
         if(hasMutation(IMutationsLib.HumanFatIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanFatIM);
         }
         if(hasMutation(IMutationsLib.HumanLungsIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanLungsIM);
         }
         if(hasMutation(IMutationsLib.HumanMetabolismIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanMetabolismIM);
         }
         if(hasMutation(IMutationsLib.HumanMusculatureIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanMusculatureIM);
         }
         if(hasMutation(IMutationsLib.HumanOvariesIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanOvariesIM);
         }
         if(hasMutation(IMutationsLib.HumanParathyroidGlandIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanParathyroidGlandIM);
         }
         if(hasMutation(IMutationsLib.HumanSecondaryHeartIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanSecondaryHeartIM);
         }
         if(hasMutation(IMutationsLib.HumanSmartsIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanSmartsIM);
         }
         if(hasMutation(IMutationsLib.HumanTesticlesIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanTesticlesIM);
         }
         if(hasMutation(IMutationsLib.HumanThyroidGlandIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanThyroidGlandIM);
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM))
         {
            _loc1_ += perkv1(IMutationsLib.HumanVersatilityIM);
         }
         End("Player","racialScore");
         return _loc1_;
      }
      
      public function howManyDifferentHumanIMYouGot() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         if(hasMutation(IMutationsLib.HumanAdrenalGlandsIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanBloodstreamIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanBonesIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanDigestiveTractIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanEyesIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanFatIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanLungsIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanMetabolismIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanMusculatureIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanOvariesIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanParathyroidGlandIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanSecondaryHeartIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanSmartsIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanTesticlesIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanThyroidGlandIM))
         {
            _loc1_ += 1;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM))
         {
            _loc1_ += 1;
         }
         return _loc1_;
      }
      
      public function increaseFromBloodlinePerks() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 2;
         if(hasPerk(PerkLib.AscensionBloodlineHeritage))
         {
            _loc1_ += 2;
         }
         return _loc1_;
      }
      
      public function chimeraScore(param1:Boolean = false) : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:Race = null;
         Begin("Player","racialScore","chimera");
         if(!param1)
         {
            this.updateRacialCache();
         }
         _loc2_ = 0;
         for each(_loc3_ in Races.AllEnabledRaces)
         {
            if(_loc3_.chimeraTier > 0 && this.isRaceCached(_loc3_,_loc3_.chimeraTier))
            {
               _loc2_++;
            }
         }
         End("Player","racialScore");
         return _loc2_;
      }
      
      public function grandchimeraScore(param1:Boolean = false) : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:Race = null;
         Begin("Player","racialScore","grandchimera");
         if(!param1)
         {
            this.updateRacialCache();
         }
         _loc2_ = 0;
         for each(_loc3_ in Races.AllEnabledRaces)
         {
            if(_loc3_.grandChimeraTier > 0 && this.isRaceCached(_loc3_,_loc3_.grandChimeraTier))
            {
               _loc2_++;
            }
         }
         End("Player","racialScore");
         return _loc2_;
      }
      
      public function mutantScore() : Number
      {
         var _loc1_:Number = NaN;
         Begin("Player","racialScore","mutant");
         _loc1_ = 0;
         if(faceType != Face.HUMAN)
         {
            _loc1_++;
         }
         if(!hasPlainSkinOnly())
         {
            _loc1_++;
         }
         if(tailType != Tail.NONE)
         {
            _loc1_++;
         }
         if(cockTotal() > 1)
         {
            _loc1_++;
         }
         if(hasCock() && hasVagina())
         {
            _loc1_++;
         }
         if(hasFuckableNipples())
         {
            _loc1_++;
         }
         if(breastRows.length > 1)
         {
            _loc1_++;
         }
         if(faceType == Face.HORSE)
         {
            if(isFurCovered())
            {
               _loc1_--;
            }
            if(tailType == Tail.HORSE)
            {
               _loc1_--;
            }
         }
         if(faceType == Face.DOG)
         {
            if(isFurCovered())
            {
               _loc1_--;
            }
            if(tailType == Tail.DOG)
            {
               _loc1_--;
            }
         }
         End("Player","racialScore");
         return _loc1_;
      }
      
      public function currentBasicJobs() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         if(hasPerk(PerkLib.JobAllRounder))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobBeastWarrior))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobEsper))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobGuardian))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobLeader))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobRanger))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobRogue))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobSeducer))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobSorcerer))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobTamer))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobTinker))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobWarrior))
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function currentAdvancedJobs() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         if(hasPerk(PerkLib.JobArtificier))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobBrawler))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobBeastlord))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobCourtesan))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobDefender))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobDervish))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobElementalConjurer))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobEnchanter))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobEromancer))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobGolemancer))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobGunslinger))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobHaruspex))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobHealer))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobHunter))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobKnight))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobMonk))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobPsychic))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobSwordsman))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.JobWarlord))
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function maxAdvancedJobs() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 3;
         if(hasPerk(PerkLib.BasicAllRounderEducation))
         {
            _loc1_ += 3;
         }
         if(hasPerk(PerkLib.IntermediateAllRounderEducation))
         {
            _loc1_ += 3;
         }
         if(hasPerk(PerkLib.AdvancedAllRounderEducation))
         {
            _loc1_ += 3;
         }
         if(hasPerk(PerkLib.ExpertAllRounderEducation))
         {
            _loc1_ += 3;
         }
         if(hasPerk(PerkLib.MasterAllRounderEducation))
         {
            _loc1_ += 3;
         }
         if(hasPerk(PerkLib.GrandMasterAllRounderEducation))
         {
            _loc1_ += 3;
         }
         return _loc1_;
      }
      
      public function freeAdvancedJobsSlots() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         _loc1_ += this.maxAdvancedJobs();
         return _loc1_ - this.currentAdvancedJobs();
      }
      
      public function currentPrestigeJobs() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         if(hasPerk(PerkLib.PrestigeJobArcaneArcher))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobArchpriest))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobBard))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobBerserker))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobBindmaster))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobDreadnought))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobDruid))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobNecromancer))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobSeer))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobSentinel))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobSoulArcher))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobSoulArtMaster))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobSpellKnight))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobStalker))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobTempest))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobWarlock))
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function maxPrestigeJobs() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 2;
         if(hasPerk(PerkLib.MunchkinAtWork))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.AscensionBuildingPrestigeX))
         {
            _loc1_ += perkv1(PerkLib.AscensionBuildingPrestigeX);
         }
         return _loc1_;
      }
      
      public function freePrestigeJobsSlots() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         _loc1_ += this.maxPrestigeJobs();
         return _loc1_ - this.currentPrestigeJobs();
      }
      
      public function currentHiddenJobs() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         if(hasPerk(PerkLib.HiddenJobBloodDemon))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.HiddenJobAsura))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.PrestigeJobGreySage))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.HiddenJobSwordImmortal))
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function maxHiddenJobs() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 1;
         if(hasPerk(PerkLib.MunchkinAtWork))
         {
            _loc1_++;
         }
         return _loc1_;
      }
      
      public function freeHiddenJobsSlots() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         _loc1_ += this.maxHiddenJobs();
         return _loc1_ - this.currentHiddenJobs();
      }
      
      public function countMutationsInSlot(param1:String) : int
      {
         var _loc2_:int = 0;
         var _loc3_:IMutationPerkType = null;
         _loc2_ = 0;
         for each(_loc3_ in IMutationsLib.mutationsArray(param1))
         {
            if(hasMutation(_loc3_))
            {
               _loc2_++;
            }
         }
         return _loc2_;
      }
      
      public function maxTotalMutationsInSlot(param1:String) : int
      {
         switch(param1)
         {
            case IMutationPerkType.SLOT_ADAPTATIONS:
               return 2 * (1 + this.maxSlotsBoost());
            case IMutationPerkType.SLOT_HEART:
            case IMutationPerkType.SLOT_MUSCLE:
            case IMutationPerkType.SLOT_MOUTH:
            case IMutationPerkType.SLOT_ADRENALS:
            case IMutationPerkType.SLOT_BLOODSTREAM:
            case IMutationPerkType.SLOT_FAT:
            case IMutationPerkType.SLOT_LUNGS:
            case IMutationPerkType.SLOT_METABOLISM:
            case IMutationPerkType.SLOT_OVARIES:
            case IMutationPerkType.SLOT_TESTICLES:
            case IMutationPerkType.SLOT_EYES:
            case IMutationPerkType.SLOT_BONE:
            case IMutationPerkType.SLOT_NERVSYS:
            case IMutationPerkType.SLOT_THYROID:
            case IMutationPerkType.SLOT_PARATHYROID:
         }
         return 1 + this.maxSlotsBoost();
      }
      
      public function maxCurrentMutationsInSlot(param1:String) : int
      {
         return this.maxTotalMutationsInSlot(param1) - this.countMutationsInSlot(param1);
      }
      
      public function maxHeartMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_HEART);
      }
      
      public function maxMusclesMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_MUSCLE);
      }
      
      public function maxMouthMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_MOUTH);
      }
      
      public function maxAdrenalGlandsMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_ADRENALS);
      }
      
      public function maxBloodstreamMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_BLOODSTREAM);
      }
      
      public function maxFatTissueMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_FAT);
      }
      
      public function maxLungsMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_LUNGS);
      }
      
      public function maxMetabolismMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_METABOLISM);
      }
      
      public function maxOvariesMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_OVARIES);
      }
      
      public function maxBallsMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_TESTICLES);
      }
      
      public function maxEyesMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_EYES);
      }
      
      public function maxPeripheralNervSysMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_NERVSYS);
      }
      
      public function maxBonesAndMarrowMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_BONE);
      }
      
      public function maxThyroidGlandMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_THYROID);
      }
      
      public function maxParathyroidGlandMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_PARATHYROID);
      }
      
      public function maxAdaptationsMutations() : Number
      {
         return this.maxCurrentMutationsInSlot(IMutationPerkType.SLOT_ADAPTATIONS);
      }
      
      public function maxSlotsBoost() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         if(hasPerk(PerkLib.AscensionAdditionalOrganMutationX))
         {
            _loc1_ += perkv1(PerkLib.AscensionAdditionalOrganMutationX);
         }
         if(hasPerk(PerkLib.HumanSupremacyAdvanced))
         {
            _loc1_ += 1;
         }
         if(hasPerk(PerkLib.MunchkinAtBioLab))
         {
            _loc1_ += 1;
         }
         return _loc1_;
      }
      
      public function lactationQ() : Number
      {
         var _loc1_:Number = NaN;
         if(biggestLactation() < 1)
         {
            return 0;
         }
         if(!hasStatusEffect(StatusEffects.LactationEndurance))
         {
            createStatusEffect(StatusEffects.LactationEndurance,1,0,0,0);
         }
         _loc1_ = biggestTitSize() * 10 * averageLactation() * statusEffectv1(StatusEffects.LactationEndurance) * totalBreasts();
         if(hasPerk(PerkLib.MilkMaid))
         {
            _loc1_ += 200 + perkv1(PerkLib.MilkMaid) * 100;
         }
         if(perkv1(IMutationsLib.LactaBovinaOvariesIM) >= 2)
         {
            _loc1_ += 200;
         }
         if(hasPerk(PerkLib.ProductivityDrugs))
         {
            _loc1_ += perkv3(PerkLib.ProductivityDrugs);
         }
         if(hasPerk(PerkLib.AscensionMilkFaucet))
         {
            _loc1_ += perkv1(PerkLib.AscensionMilkFaucet) * 200;
         }
         if(perkv1(IMutationsLib.HumanOvariesIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ *= 2;
         }
         if(perkv1(IMutationsLib.LactaBovinaOvariesIM) >= 3)
         {
            if(perkv1(IMutationsLib.LactaBovinaOvariesIM) >= 4)
            {
               _loc1_ *= 3;
            }
            else
            {
               _loc1_ *= 2.5;
            }
         }
         if(this.necklaceName == "Cow bell")
         {
            _loc1_ *= 1.5;
         }
         if(this.armor == game.armors.CGUNSLI)
         {
            _loc1_ *= 1.5;
         }
         if(this.headJewelry == game.headjewelries.COWHAT)
         {
            _loc1_ *= 1.25;
         }
         if(this.upperGarment == game.undergarments.COW_BRA)
         {
            _loc1_ *= 1.5;
         }
         if(this.lowerGarment == game.undergarments.COW_PANTY)
         {
            _loc1_ *= 1.5;
         }
         if(statusEffectv1(StatusEffects.LactationReduction) >= 48)
         {
            _loc1_ *= 1.5;
         }
         if(_loc1_ >= Utils.MAX_SAFE_NUMBER_VALUE)
         {
            _loc1_ = Utils.MAX_SAFE_NUMBER_VALUE;
         }
         return _loc1_;
      }
      
      public function isLactating() : Boolean
      {
         return this.lactationQ() > 0;
      }
      
      public function cuntChange(param1:Number, param2:Boolean, param3:Boolean = false, param4:Boolean = true, param5:int = 0) : Boolean
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = false;
         if(vaginas.length == 0)
         {
            return false;
         }
         _loc6_ = vaginas[param5].virgin;
         _loc7_ = cuntChangeNoDisplay(param1);
         _loc8_ = _loc6_ && !vaginas[param5].virgin;
         if(_loc8_)
         {
            if(param3)
            {
               this.outputText("  ");
            }
            this.outputText("<b>Your hymen is torn, robbing you of your virginity.</b>");
            if(param4)
            {
               this.outputText("  ");
            }
         }
         if(param2 && _loc7_)
         {
            if(_loc8_)
            {
               if(!param4)
               {
                  this.outputText("  ");
               }
            }
            else if(param3)
            {
               this.outputText("  ");
            }
            if(vaginas[param5].vaginalLooseness == VaginaClass.LOOSENESS_LEVEL_CLOWN_CAR)
            {
               this.outputText("<b>Your " + Appearance.vaginaDescript(this,param5) + " is stretched painfully wide, large enough to accommodate most beasts and demons.</b>");
            }
            if(vaginas[param5].vaginalLooseness == VaginaClass.LOOSENESS_GAPING_WIDE)
            {
               this.outputText("<b>Your " + Appearance.vaginaDescript(this,param5) + " is stretched so wide that it gapes continually.</b>");
            }
            if(vaginas[param5].vaginalLooseness == VaginaClass.LOOSENESS_GAPING)
            {
               this.outputText("<b>Your " + Appearance.vaginaDescript(this,param5) + " painfully stretches, the lips now wide enough to gape slightly.</b>");
            }
            if(vaginas[param5].vaginalLooseness == VaginaClass.LOOSENESS_LOOSE)
            {
               this.outputText("<b>Your " + Appearance.vaginaDescript(this,param5) + " is now very loose.</b>");
            }
            if(vaginas[param5].vaginalLooseness == VaginaClass.LOOSENESS_NORMAL)
            {
               this.outputText("<b>Your " + Appearance.vaginaDescript(this,param5) + " is now a little loose.</b>");
            }
            if(vaginas[param5].vaginalLooseness == VaginaClass.LOOSENESS_TIGHT)
            {
               this.outputText("<b>Your " + Appearance.vaginaDescript(this,param5) + " is stretched out to a more normal size.</b>");
            }
            if(param4)
            {
               this.outputText("  ");
            }
         }
         return _loc7_;
      }
      
      public function buttChange(param1:Number, param2:Boolean, param3:Boolean = true, param4:Boolean = true) : Boolean
      {
         var _loc5_:Boolean = false;
         _loc5_ = buttChangeNoDisplay(param1);
         if(_loc5_ && param2)
         {
            if(param3)
            {
               this.outputText("  ");
            }
            this.buttChangeDisplay();
            if(param4)
            {
               this.outputText("  ");
            }
         }
         return _loc5_;
      }
      
      public function refillHunger(param1:Number = 0, param2:Boolean = true, param3:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         _loc4_ = false;
         if(flags[kFLAGS.HUNGER_ENABLED] > 0)
         {
            _loc4_ = true;
         }
         if(_loc4_)
         {
            if(flags[kFLAGS.CURSE_OF_THE_JIANGSHI] == 2 || flags[kFLAGS.CURSE_OF_THE_JIANGSHI] == 3)
            {
               _loc4_ = false;
            }
            else if(hasPerk(PerkLib.EmptyVessel) || hasPerk(PerkLib.SpiritualHunger))
            {
               _loc4_ = false;
            }
            else if(hasPerk(PerkLib.DeadMetabolism))
            {
               _loc4_ = false;
            }
            else if(hasPerk(PerkLib.GargoylePure) || hasPerk(PerkLib.GargoyleCorrupted))
            {
               _loc4_ = false;
            }
         }
         if((perkv1(IMutationsLib.FiendishMetabolismIM) >= 1 || perkv1(IMutationsLib.UndeadMetabolismIM) >= 1) && !param3)
         {
            _loc4_ = false;
         }
         if(_loc4_)
         {
            _loc5_ = this.hunger;
            _loc6_ = 0;
            _loc7_ = 0;
            _loc7_ += 10;
            if(hasPerk(PerkLib.IronStomach))
            {
               _loc7_ += 5;
            }
            if(hasPerk(PerkLib.IronStomachEx))
            {
               _loc7_ += 10;
            }
            if(hasPerk(PerkLib.IronStomachSu))
            {
               _loc7_ += 15;
            }
            if(perkv1(IMutationsLib.HumanDigestiveTractIM) >= 1)
            {
               _loc7_ += 10;
            }
            if(perkv1(IMutationsLib.HumanDigestiveTractIM) >= 2)
            {
               _loc7_ += 15;
            }
            if(perkv1(IMutationsLib.HumanDigestiveTractIM) >= 3)
            {
               _loc7_ += 20;
            }
            if(perkv1(IMutationsLib.HumanDigestiveTractIM) >= 4)
            {
               _loc7_ += 25 + Math.round(maxHunger() * 0.1);
            }
            if(perkv1(IMutationsLib.HumanDigestiveTractIM) >= 1)
            {
               param1 = Math.round(param1 * this.postConsumptionMlt());
            }
            this.hunger += param1;
            if(this.hunger < 0)
            {
               this.hunger = 0;
            }
            if(this.hunger > maxHunger() + _loc7_)
            {
               if(perkv1(IMutationsLib.UndeadMetabolismIM) >= 1)
               {
                  removeCurse("lib.mult",0.02,1);
                  _loc8_ = 5 * perkv1(IMutationsLib.UndeadMetabolismIM);
                  if(hasStatusEffect(StatusEffects.UndeadMetabolism))
                  {
                     if(statusEffectv1(StatusEffects.UndeadMetabolism) < 10 * _loc8_)
                     {
                        if(statusEffectv1(StatusEffects.UndeadMetabolism) + _loc8_ > 10 * _loc8_)
                        {
                           addStatusValue(StatusEffects.UndeadMetabolism,1,_loc8_);
                        }
                     }
                  }
                  else
                  {
                     createStatusEffect(StatusEffects.UndeadMetabolism,_loc8_,0,0,0);
                  }
               }
               else
               {
                  _loc6_ = Math.ceil((this.hunger - (maxHunger() + _loc7_)) / _loc7_);
                  modThickness(this.maxThicknessCap(),_loc6_);
               }
               this.hunger = maxHunger();
            }
            if(this.hunger > _loc5_)
            {
               CoC.instance.mainViewManager.showStatUp("hunger");
            }
            if(param2)
            {
               this.outputText("\n\n");
            }
            if(this.hunger < maxHunger() * 0.1)
            {
               this.outputText("<b>You still need to eat more. </b>");
            }
            else if(this.hunger >= maxHunger() * 0.1 && this.hunger < maxHunger() * 0.25)
            {
               this.outputText("<b>You are no longer starving but you still need to eat more. </b>");
            }
            else if(this.hunger >= maxHunger() * 0.25 && this.hunger < maxHunger() * 0.5)
            {
               this.outputText("<b>The growling sound in your stomach seems to quiet down. </b>");
            }
            else if(this.hunger >= maxHunger() * 0.5 && this.hunger < maxHunger() * 0.75)
            {
               this.outputText("<b>Your stomach no longer growls. </b>");
            }
            else if(this.hunger >= maxHunger() * 0.75 && this.hunger < maxHunger() * 0.9)
            {
               this.outputText("<b>You feel so satisfied. </b>");
            }
            else if(this.hunger >= maxHunger() * 0.9)
            {
               this.outputText("<b>Your stomach feels so full. </b>");
            }
            if(_loc6_ > 0)
            {
               this.outputText("<b>You feel like you\'ve put on some weight. </b>");
            }
            EngineCore.awardAchievement("Tastes Like Chicken ",kACHIEVEMENTS.REALISTIC_TASTES_LIKE_CHICKEN);
            if(_loc5_ < 1 && this.hunger >= 100)
            {
               EngineCore.awardAchievement("Champion Needs Food Badly (1)",kACHIEVEMENTS.REALISTIC_CHAMPION_NEEDS_FOOD);
            }
            if(_loc5_ < 1 && this.hunger >= 250)
            {
               EngineCore.awardAchievement("Champion Needs Food Badly (2)",kACHIEVEMENTS.REALISTIC_CHAMPION_NEEDS_FOOD_2);
            }
            if(_loc5_ < 1 && this.hunger >= 500)
            {
               EngineCore.awardAchievement("Champion Needs Food Badly (3)",kACHIEVEMENTS.REALISTIC_CHAMPION_NEEDS_FOOD_3);
            }
            if(_loc5_ < 1 && this.hunger >= 1000)
            {
               EngineCore.awardAchievement("Champion Needs Food Badly (4)",kACHIEVEMENTS.REALISTIC_CHAMPION_NEEDS_FOOD_4);
            }
            if(_loc5_ < 1 && this.hunger >= 2500)
            {
               EngineCore.awardAchievement("Champion Needs Food Badly (5)",kACHIEVEMENTS.REALISTIC_CHAMPION_NEEDS_FOOD_5);
            }
            if(_loc5_ >= 90)
            {
               EngineCore.awardAchievement("Glutton ",kACHIEVEMENTS.REALISTIC_GLUTTON);
            }
            if(_loc5_ >= 240)
            {
               EngineCore.awardAchievement("Epic Glutton ",kACHIEVEMENTS.REALISTIC_EPIC_GLUTTON);
            }
            if(_loc5_ >= 490)
            {
               EngineCore.awardAchievement("Legendary Glutton ",kACHIEVEMENTS.REALISTIC_LEGENDARY_GLUTTON);
            }
            if(_loc5_ >= 990)
            {
               EngineCore.awardAchievement("Mythical Glutton ",kACHIEVEMENTS.REALISTIC_MYTHICAL_GLUTTON);
            }
            if(this.hunger > _loc5_)
            {
               CoC.instance.mainViewManager.showStatUp("hunger");
            }
            dynStats("lus",0,"scale",false);
            EngineCore.statScreenRefresh();
         }
      }
      
      public function refillGargoyleHunger(param1:Number = 0, param2:Boolean = true) : void
      {
         var _loc3_:Number = NaN;
         _loc3_ = this.hunger;
         this.hunger += param1;
         if(this.hunger > maxHunger())
         {
            this.hunger = maxHunger();
         }
         if(this.hunger > _loc3_)
         {
            CoC.instance.mainViewManager.showStatUp("hunger");
         }
         if(param2)
         {
            this.outputText("\n");
         }
         if(this.hunger > _loc3_)
         {
            CoC.instance.mainViewManager.showStatUp("hunger");
         }
         dynStats("lus",0,"scale",false);
         EngineCore.statScreenRefresh();
      }
      
      public function damageHunger(param1:Number = 0) : void
      {
         var _loc2_:Number = NaN;
         _loc2_ = this.hunger;
         this.hunger -= param1;
         if(this.hunger < 0)
         {
            this.hunger = 0;
         }
         if(this.hunger < _loc2_)
         {
            CoC.instance.mainViewManager.showStatDown("hunger");
         }
         dynStats("lus",0,"scale",false);
      }
      
      public function postConsumptionMlt() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 1;
         if(perkv1(IMutationsLib.HumanDigestiveTractIM) >= 1)
         {
            _loc1_ += 0.1;
         }
         if(perkv1(IMutationsLib.HumanDigestiveTractIM) >= 2)
         {
            _loc1_ += 0.2;
         }
         if(perkv1(IMutationsLib.HumanDigestiveTractIM) >= 3)
         {
            _loc1_ += 0.3;
         }
         if(perkv1(IMutationsLib.HumanDigestiveTractIM) >= 4)
         {
            _loc1_ += 0.4;
         }
         return _loc1_;
      }
      
      public function get corruptionTolerance() : int
      {
         if(flags[kFLAGS.CORRUPTION_TOLERANCE_MODE] == 1)
         {
            return 0;
         }
         if(flags[kFLAGS.CORRUPTION_TOLERANCE_MODE] == 2)
         {
            return 400;
         }
         return perkv1(PerkLib.AscensionTolerance) * this.corruptionMultii() * (CoC.instance.gameSettings.sceneHunter_inst.other ? 20 : 10);
      }
      
      public function get corAdjustedUp() : Number
      {
         return boundFloat(0,cor + this.corruptionTolerance,100);
      }
      
      public function get corAdjustedDown() : Number
      {
         return boundFloat(0,cor - this.corruptionTolerance,100);
      }
      
      public function playerCorruption() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = cor;
         return _loc1_ + 100;
      }
      
      public function playerCorruption2() : Number
      {
         var _loc1_:Number = NaN;
         return 200;
      }
      
      public function corruptionMultii() : Number
      {
         var _loc1_:Number = NaN;
         return 1;
      }
      
      public function demonificationCorruptionThreshold() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 50;
         _loc1_ -= Math.round(cor / 4);
         if(_loc1_ < 25)
         {
            _loc1_ = 25;
         }
         if(_loc1_ > 75)
         {
            _loc1_ = 75;
         }
         return _loc1_;
      }
      
      public function loosingSoulCohesion(param1:Number = 0) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc2_ = param1;
         if(this.blockingSoulCohesionLoss() || hasPerk(PerkLib.ExanimationIII) || hasPerk(PerkLib.AlteredAnima))
         {
            _loc2_ = 0;
         }
         if(statusEffectv2(StatusEffects.SoulCohesion) > 0 && _loc2_ > 0)
         {
            if(statusEffectv2(StatusEffects.SoulCohesion) > _loc2_)
            {
               addStatusValue(StatusEffects.SoulCohesion,2,-_loc2_);
               _loc2_ = 0;
            }
            else
            {
               _loc3_ = _loc2_ - statusEffectv2(StatusEffects.SoulCohesion);
               addStatusValue(StatusEffects.SoulCohesion,2,-_loc3_);
               _loc2_ -= _loc3_;
            }
         }
         if(_loc2_ > 0)
         {
            addStatusValue(StatusEffects.SoulCohesion,1,_loc2_);
         }
      }
      
      public function fuckingWithDemons(param1:Number = 0) : void
      {
         if(hasStatusEffect(StatusEffects.SoulCohesion))
         {
            this.loosingSoulCohesion(param1);
         }
         else
         {
            createStatusEffect(StatusEffects.SoulCohesion,param1,0,0,0);
         }
      }
      
      public function playerMinionsCount() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         if(hasStatusEffect(StatusEffects.SummonedElementals))
         {
            _loc1_ += statusEffectv1(StatusEffects.SummonedElementals);
            _loc1_ += statusEffectv2(StatusEffects.SummonedElementals);
            _loc1_ += statusEffectv3(StatusEffects.SummonedElementals);
         }
         if(flags[kFLAGS.PERMANENT_GOLEMS_BAG] > 0)
         {
            _loc1_ += flags[kFLAGS.PERMANENT_GOLEMS_BAG];
         }
         if(flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] > 0)
         {
            _loc1_ += flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG];
         }
         if(flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG] > 0)
         {
            _loc1_ += flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG];
         }
         if(hasPerk(PerkLib.JobHaruspex))
         {
            _loc1_ += perkv2(PerkLib.JobHaruspex);
            _loc1_ += perkv1(PerkLib.BoneyBow);
            _loc1_ += perkv1(PerkLib.BoneyWand);
            _loc1_ += perkv1(PerkLib.BoneGiants);
            _loc1_ += perkv1(PerkLib.BoneBallistaSkelies);
            _loc1_ += perkv1(PerkLib.GigachadSkeletalMages);
         }
         if(hasPerk(PerkLib.MummyLord) && perkv1(PerkLib.MummyLord) > 0)
         {
            _loc1_ += perkv1(PerkLib.MummyLord);
         }
         if(hasPerk(PerkLib.UndeadLord) && perkv1(PerkLib.UndeadLord) > 0)
         {
            _loc1_ += perkv1(PerkLib.UndeadLord);
         }
         if(hasPerk(PerkLib.FungalNobility) && perkv1(PerkLib.FungalNobility) > 0)
         {
            _loc1_ += perkv1(PerkLib.FungalNobility);
         }
         if(hasPerk(PerkLib.JobTamer))
         {
            _loc1_ += SceneLib.campMakeWinions.currentTamedMonstersIncludingGroupsCount();
         }
         return _loc1_;
      }
      
      public function newGamePlusMod() : int
      {
         return CoC.instance.newGamePlusMod();
      }
      
      public function buttChangeDisplay() : void
      {
         if(ass.analLooseness == 5)
         {
            this.outputText("<b>Your " + Appearance.assholeDescript(this) + " is stretched even wider, capable of taking even the largest of demons and beasts.</b>");
         }
         if(ass.analLooseness == 4)
         {
            this.outputText("<b>Your " + Appearance.assholeDescript(this) + " becomes so stretched that it gapes continually.</b>");
         }
         if(ass.analLooseness == 3)
         {
            this.outputText("<b>Your " + Appearance.assholeDescript(this) + " is now very loose.</b>");
         }
         if(ass.analLooseness == 2)
         {
            this.outputText("<b>Your " + Appearance.assholeDescript(this) + " is now a little loose.</b>");
         }
         if(ass.analLooseness == 1)
         {
            this.outputText("<b>You have lost your anal virginity.</b>");
         }
      }
      
      public function slimeFeed(param1:int = 1) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:String = null;
         while(param1-- > 1)
         {
            this.slimeFeed(1);
         }
         if(hasStatusEffect(StatusEffects.SlimeCraving))
         {
            changeStatusValue(StatusEffects.SlimeCraving,1,0);
            if(!hasStatusEffect(StatusEffects.SlimeCravingFeed))
            {
               createStatusEffect(StatusEffects.SlimeCravingFeed,0,0,0,0);
            }
            _loc2_ = 30;
            if(this.hunger + _loc2_ > maxHunger())
            {
               _loc2_ = maxHunger() - this.hunger - 1;
            }
            this.refillHunger(_loc2_);
            this.slimeGrowth();
         }
         if(hasPerk(PerkLib.Diapause))
         {
            flags[kFLAGS.DIAPAUSE_FLUID_STORE] += 3 + rand(3);
            flags[kFLAGS.DIAPAUSE_DISPLAYED] = 1;
         }
         if(perkv1(IMutationsLib.SlimeMetabolismIM) >= 1)
         {
            _loc3_ = 0.01;
            _loc3_ += 0.01 * perkv1(IMutationsLib.SlimeMetabolismIM);
            this.pc.HPChange(Math.round(maxHP() * _loc3_),true,false);
            this.pc.ManaChange(Math.round(maxMana() * _loc3_));
            EngineCore.changeFatigue(-Math.round(maxFatigue() * _loc3_));
         }
         if(perkv1(IMutationsLib.SlimeMetabolismIM) >= 3 && !hasStatusEffect(StatusEffects.PostfluidIntakeRegeneration))
         {
            createStatusEffect(StatusEffects.PostfluidIntakeRegeneration,0,0,0,0);
         }
         if(perkv1(IMutationsLib.SlimeMetabolismIM) >= 4 && (statStore.hasBuff("Weakened") || statStore.hasBuff("Drained") || statStore.hasBuff("Damaged")))
         {
            for each(_loc4_ in ["str","spe","tou","int","wis","lib","sens"])
            {
               removeCurse(_loc4_,5,1);
               removeCurse(_loc4_,5,2);
               removeCurse(_loc4_,5,3);
            }
            if(_loc4_ != "sens")
            {
               removeCurse(_loc4_ + ".mult",0.05,1);
               removeCurse(_loc4_ + ".mult",0.05,2);
               removeCurse(_loc4_ + ".mult",0.05,3);
            }
         }
         if(isGargoyle() && hasPerk(PerkLib.GargoyleCorrupted))
         {
            this.refillGargoyleHunger(30);
         }
         if((this.isRace(Races.JIANGSHI) || this.isRace(Races.MUMMY)) && hasPerk(PerkLib.EnergyDependent))
         {
            this.EnergyDependentRestore();
         }
      }
      
      public function fiendishMetabolismNFER() : Boolean
      {
         if(perkv1(IMutationsLib.FiendishMetabolismIM) >= 2)
         {
            return true;
         }
         return false;
      }
      
      public function undeadMetabolismNFER() : Boolean
      {
         if(perkv1(IMutationsLib.UndeadMetabolismIM) >= 1)
         {
            return true;
         }
         return false;
      }
      
      public function minoCumAddiction(param1:Number = 10) : void
      {
         ++flags[kFLAGS.MINOCUM_INTAKES];
         if(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] < 0)
         {
            flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] = 0;
         }
         if(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_STATE] < 0)
         {
            flags[kFLAGS.MINOTAUR_CUM_ADDICTION_STATE] = 0;
         }
         if(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] > 120)
         {
            flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] = 120;
         }
         flags[kFLAGS.TIME_SINCE_LAST_CONSUMED_MINOTAUR_CUM] = 0;
         if(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] >= 60 && param1 > 0)
         {
            param1 /= 2;
         }
         if(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] >= 80 && param1 > 0)
         {
            param1 /= 2;
         }
         if(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] >= 90 && param1 > 0)
         {
            param1 /= 2;
         }
         if(hasPerk(PerkLib.MinotaurCumResistance) || hasPerk(PerkLib.ManticoreCumAddict) || hasPerk(PerkLib.HaltedVitals) || hasPerk(PerkLib.LactaBovineImmunity) || this.fiendishMetabolismNFER() || this.undeadMetabolismNFER())
         {
            param1 *= 0;
         }
         if(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_STATE] == 2)
         {
            param1 += 5;
         }
         if(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_STATE] == 3)
         {
            param1 += 10;
         }
         param1 = Math.round(param1 * 100) / 100;
         if(param1 > 50)
         {
            param1 = 50;
         }
         if(param1 < -50)
         {
            param1 = -50;
         }
         if(!hasPerk(PerkLib.ManticoreCumAddict) && !hasPerk(PerkLib.LactaBovineImmunity) && this.necklaceName != "Cow bell" && !this.fiendishMetabolismNFER() && !this.undeadMetabolismNFER())
         {
            flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] += param1;
         }
         if(hasPerk(PerkLib.MinotaurCumResistance))
         {
            flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] = 0;
         }
         if(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] > 120)
         {
            flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] = 120;
         }
         if(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] < 0)
         {
            flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] = 0;
         }
      }
      
      public function hasSpells() : Boolean
      {
         return this.spellCount() > 0 || hasPerk(PerkLib.JobSorcerer);
      }
      
      public function spellCount() : Number
      {
         return [StatusEffects.KnowsAcidRain,StatusEffects.KnowsAcidSpray,StatusEffects.KnowsAegis,StatusEffects.KnowsArcticGale,StatusEffects.KnowsArouse,StatusEffects.KnowsBalanceOfLife,StatusEffects.KnowsBlind,StatusEffects.KnowsBlink,StatusEffects.KnowsBlizzard,StatusEffects.KnowsBloodChains,StatusEffects.KnowsBloodExplosion,StatusEffects.KnowsBloodField,StatusEffects.KnowsBloodMissiles,StatusEffects.KnowsBloodShield,StatusEffects.KnowsBloodWave,StatusEffects.KnowsBoneArmor,StatusEffects.KnowsBoneshatter,StatusEffects.KnowsBoneSpirit,StatusEffects.KnowsChainLighting,StatusEffects.KnowsCharge,StatusEffects.KnowsChargeA,StatusEffects.KnowsClearMind,StatusEffects.KnowsCorrosiveWave,StatusEffects.KnowsCure,StatusEffects.KnowsConsumingDarkness,StatusEffects.KnowsCurseOfDesire,StatusEffects.KnowsCurseOfWeeping,StatusEffects.KnowsDarknessShard,StatusEffects.KnowsDivineShield,StatusEffects.KnowsDuskWave,StatusEffects.KnowsExorcise,StatusEffects.KnowsEnergyDrain,StatusEffects.KnowsFireStorm,StatusEffects
         .KnowsHeal,StatusEffects.KnowsHydroAcid,StatusEffects.KnowsIceRain,StatusEffects.KnowsIceSpike,StatusEffects.KnowsLifeSiphon,StatusEffects.KnowsLifestealEnchantment,StatusEffects.KnowsLifetap,StatusEffects.KnowsLightningBolt,StatusEffects.KnowsManaShield,StatusEffects.KnowsMentalShield,StatusEffects.KnowsMeteorShower,StatusEffects.KnowsMight,StatusEffects.KnowsPolarMidnight,StatusEffects.KnowsNosferatu,StatusEffects.KnowsRegenerate,StatusEffects.KnowsRestore,StatusEffects.KnowsShatterstone,StatusEffects.KnowsStalagmite,StatusEffects.KnowsTearsOfDenial,StatusEffects.KnowsThunderstorm,StatusEffects.KnowsWaterBall,StatusEffects.KnowsWaterSphere,StatusEffects.KnowsWhitefire,StatusEffects.KnowsWindBlast,StatusEffects.KnowsWindBullet].filter(function(param1:StatusEffectType, param2:int, param3:Array):Boolean
         {
            return this.hasStatusEffect(param1);
         },this).length;
      }
      
      public function spellCountWhiteBlack() : Number
      {
         return [StatusEffects.KnowsIceSpike,StatusEffects.KnowsDarknessShard,StatusEffects.KnowsMight,StatusEffects.KnowsBlink,StatusEffects.KnowsRegenerate,StatusEffects.KnowsArouse,StatusEffects.KnowsWhitefire,StatusEffects.KnowsLightningBolt,StatusEffects.KnowsCharge,StatusEffects.KnowsChargeA,StatusEffects.KnowsHeal,StatusEffects.KnowsBlind,StatusEffects.KnowsPyreBurst,StatusEffects.KnowsChainLighting,StatusEffects.KnowsArcticGale,StatusEffects.KnowsDuskWave,StatusEffects.KnowsBlizzard,StatusEffects.KnowsNosferatu,StatusEffects.KnowsCure,StatusEffects.KnowsMentalShield,StatusEffects.KnowsFireStorm,StatusEffects.KnowsIceRain].filter(function(param1:StatusEffectType, param2:int, param3:Array):Boolean
         {
            return this.hasStatusEffect(param1);
         },this).length;
      }
      
      public function enemiesKillCount() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = flags[kFLAGS.THIEFS_KILLED] + flags[kFLAGS.GOBLINS_KILLED] + flags[kFLAGS.HELLHOUNDS_KILLED] + flags[kFLAGS.IMPS_KILLED] + flags[kFLAGS.MINOTAURS_KILLED] + flags[kFLAGS.TRUE_DEMONS_KILLED];
         if(hasStatusEffect(StatusEffects.SoulEaterCounters1))
         {
            _loc1_ += statusEffectv1(StatusEffects.SoulEaterCounters1);
            _loc1_ += statusEffectv2(StatusEffects.SoulEaterCounters1);
         }
         return _loc1_;
      }
      
      public function armorDescript(param1:String = "gear") : String
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         _loc2_ = [];
         _loc3_ = "";
         if(!this.armor.isNothing)
         {
            _loc2_.push(this.armor.name);
         }
         if(!this.upperGarment.isNothing)
         {
            _loc2_.push(this.upperGarmentName);
         }
         if(!this.lowerGarment.isNothing)
         {
            _loc2_.push(this.lowerGarmentName);
         }
         if(_loc2_.length > 0)
         {
            _loc3_ = formatStringArray(_loc2_);
         }
         if(this.upperGarment.isNothing && this.lowerGarment.isNothing && this.armor.isNothing)
         {
            _loc3_ = param1;
         }
         return _loc3_;
      }
      
      public function clothedOrNaked(param1:String, param2:String = "") : String
      {
         return this.armorDescript() != "gear" ? param1 : param2;
      }
      
      public function clothedOrNakedLower(param1:String, param2:String = "") : String
      {
         return this.armorName != "gear" && !(this.armorName == "lethicite armor" && this.lowerGarmentName == "nothing") && !isTaur() ? param1 : param2;
      }
      
      public function addToWornClothesArray(param1:Armor) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.previouslyWornClothes.length)
         {
            if(this.previouslyWornClothes[_loc2_] == param1.shortName)
            {
               return;
            }
            _loc2_++;
         }
         this.previouslyWornClothes.push(param1.shortName);
      }
      
      public function shrinkTits(param1:Boolean = false, param2:Boolean = true, param3:int = -1) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         if(Boolean(flags[kFLAGS.HYPER_HAPPY]) && !param1)
         {
            return;
         }
         if(breastRows.length == 1 || param3 >= 0)
         {
            _loc4_ = param3 >= 0 ? param3 : 0;
            if(breastRows[_loc4_].breastRating > 0)
            {
               _loc5_ = 1;
               --breastRows[_loc4_].breastRating;
               if(breastRows[_loc4_].breastRating >= 1 && rand(2) == 0 && !hasPerk(PerkLib.BigTits))
               {
                  _loc5_++;
                  --breastRows[_loc4_].breastRating;
               }
               if(breastRows[_loc4_].breastRating < 0)
               {
                  breastRows[_loc4_].breastRating = 0;
               }
               if(_loc5_ == 1)
               {
                  this.outputText("\n\nYou feel a weight lifted from you, and realize your breasts have shrunk!  With a quick measure, you determine they\'re now " + breastCup(0) + "s.");
               }
               if(_loc5_ == 2)
               {
                  this.outputText("\n\nYou feel significantly lighter.  Looking down, you realize your breasts are much smaller!  With a quick measure, you determine they\'re now " + breastCup(0) + "s.");
               }
            }
         }
         else if(breastRows.length > 1)
         {
            this.outputText("\n");
            _loc6_ = 0;
            _loc7_ = breastRows.length;
            while(_loc7_ > 0)
            {
               _loc7_--;
               if(breastRows[_loc7_].breastRating > 0)
               {
                  --breastRows[_loc7_].breastRating;
                  if(breastRows[_loc7_].breastRating < 0)
                  {
                     breastRows[_loc7_].breastRating = 0;
                  }
                  _loc6_++;
                  this.outputText("\n");
                  if(_loc7_ < breastRows.length - 1)
                  {
                     this.outputText("...and y");
                  }
                  else
                  {
                     this.outputText("Y");
                  }
                  this.outputText("our " + breastDescript(_loc7_) + " shrink, dropping to " + breastCup(_loc7_) + "s.");
               }
               if(breastRows[_loc7_].breastRating < 0)
               {
                  breastRows[_loc7_].breastRating = 0;
               }
            }
            if(_loc6_ == 2)
            {
               this.outputText("\nYou feel so much lighter after the change.");
            }
            if(_loc6_ == 3)
            {
               this.outputText("\nWithout the extra weight you feel particularly limber.");
            }
            if(_loc6_ >= 4)
            {
               this.outputText("\nIt feels as if the weight of the world has been lifted from your shoulders, or in this case, your chest.");
            }
         }
      }
      
      public function growTits(param1:Number, param2:Number, param3:Boolean, param4:Number) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         if(breastRows.length == 0)
         {
            return;
         }
         _loc5_ = 0;
         _loc6_ = 0;
         if(hasPerk(PerkLib.BigTits) && rand(3) == 0 && param1 < 1)
         {
            param1 = 1;
         }
         _loc7_ = breastRows.length;
         if(param4 == 1 || param4 == 4)
         {
            while(param2 > 0)
            {
               if(param4 == 1)
               {
                  _loc5_ = smallestTitRow();
               }
               else
               {
                  _loc5_ = param2 - 1;
                  param2 = 0;
               }
               _loc6_ += param1;
               _loc7_ = param1;
               if(!flags[kFLAGS.HYPER_HAPPY])
               {
                  if(breastRows[_loc5_].breastRating > 3)
                  {
                     if(!hasPerk(PerkLib.BigTits))
                     {
                        _loc7_ /= 1.5;
                     }
                     else
                     {
                        _loc7_ /= 1.3;
                     }
                  }
                  if(breastRows[_loc5_].breastRating > 7)
                  {
                     if(!hasPerk(PerkLib.BigTits))
                     {
                        _loc7_ /= 2;
                     }
                     else
                     {
                        _loc7_ /= 1.5;
                     }
                  }
                  if(breastRows[_loc5_].breastRating > 12)
                  {
                     if(!hasPerk(PerkLib.BigTits))
                     {
                        _loc7_ /= 2;
                     }
                     else
                     {
                        _loc7_ /= 1.5;
                     }
                  }
               }
               breastRows[_loc5_].breastRating += _loc7_;
               param2--;
            }
         }
         if(!flags[kFLAGS.HYPER_HAPPY])
         {
            if(breastRows[0].breastRating > 3)
            {
               if(!hasPerk(PerkLib.BigTits))
               {
                  param1 /= 1.5;
               }
               else
               {
                  param1 /= 1.3;
               }
            }
            if(breastRows[0].breastRating > 7)
            {
               if(!hasPerk(PerkLib.BigTits))
               {
                  param1 /= 2;
               }
               else
               {
                  param1 /= 1.5;
               }
            }
            if(breastRows[0].breastRating > 12)
            {
               if(!hasPerk(PerkLib.BigTits))
               {
                  param1 /= 2;
               }
               else
               {
                  param1 /= 1.5;
               }
            }
         }
         if(param4 == 2)
         {
            _loc7_ = 0;
            while(param2 > 0)
            {
               if(_loc7_ + 1 > breastRows.length)
               {
                  _loc7_ = 0;
               }
               breastRows[_loc7_].breastRating += param1;
               _loc7_++;
               _loc6_ += param1;
               param2--;
            }
         }
         if(param4 == 3)
         {
            while(param2 > 0)
            {
               param2--;
               breastRows[0].breastRating += param1;
               _loc6_ += param1;
            }
         }
         if(param3)
         {
            if(param4 < 3)
            {
               if(param1 <= 2)
               {
                  if(breastRows.length > 1)
                  {
                     this.outputText("Your rows of " + breastDescript(0) + " jiggle with added weight, growing a bit larger.");
                  }
                  if(breastRows.length == 1)
                  {
                     this.outputText("Your " + breastDescript(0) + " jiggle with added weight as they expand, growing a bit larger.");
                  }
               }
               else if(param1 <= 4)
               {
                  if(breastRows.length > 1)
                  {
                     this.outputText("You stagger as your chest gets much heavier.  Looking down, you watch with curiosity as your rows of " + breastDescript(0) + " expand significantly.");
                  }
                  if(breastRows.length == 1)
                  {
                     this.outputText("You stagger as your chest gets much heavier.  Looking down, you watch with curiosity as your " + breastDescript(0) + " expand significantly.");
                  }
               }
               else
               {
                  if(breastRows.length > 1)
                  {
                     this.outputText("You drop to your knees from a massive change in your body\'s center of gravity.  Your " + breastDescript(0) + " tingle strongly, growing disturbingly large.");
                  }
                  if(breastRows.length == 1)
                  {
                     this.outputText("You drop to your knees from a massive change in your center of gravity.  The tingling in your " + breastDescript(0) + " intensifies as they continue to grow at an obscene rate.");
                  }
               }
               if(biggestTitSize() >= 8.5 && nippleLength < 2)
               {
                  this.outputText("  A tender ache starts at your " + nippleDescript(0) + "s as they grow to match your burgeoning breast-flesh.");
                  nippleLength = 2;
               }
               if(biggestTitSize() >= 7 && nippleLength < 1)
               {
                  this.outputText("  A tender ache starts at your " + nippleDescript(0) + "s as they grow to match your burgeoning breast-flesh.");
                  nippleLength = 1;
               }
               if(biggestTitSize() >= 5 && nippleLength < 0.75)
               {
                  this.outputText("  A tender ache starts at your " + nippleDescript(0) + "s as they grow to match your burgeoning breast-flesh.");
                  nippleLength = 0.75;
               }
               if(biggestTitSize() >= 3 && nippleLength < 0.5)
               {
                  this.outputText("  A tender ache starts at your " + nippleDescript(0) + "s as they grow to match your burgeoning breast-flesh.");
                  nippleLength = 0.5;
               }
            }
            else
            {
               if(param1 <= 2)
               {
                  if(breastRows.length > 1)
                  {
                     this.outputText("Your top row of " + breastDescript(0) + " jiggles with added weight as it expands, growing a bit larger.");
                  }
                  if(breastRows.length == 1)
                  {
                     this.outputText("Your row of " + breastDescript(0) + " jiggles with added weight as it expands, growing a bit larger.");
                  }
               }
               if(param1 > 2 && param1 <= 4)
               {
                  if(breastRows.length > 1)
                  {
                     this.outputText("You stagger as your chest gets much heavier.  Looking down, you watch with curiosity as your top row of " + breastDescript(0) + " expand significantly.");
                  }
                  if(breastRows.length == 1)
                  {
                     this.outputText("You stagger as your chest gets much heavier.  Looking down, you watch with curiosity as your " + breastDescript(0) + " expand significantly.");
                  }
               }
               if(param1 > 4)
               {
                  if(breastRows.length > 1)
                  {
                     this.outputText("You drop to your knees from a massive change in your body\'s center of gravity.  Your top row of " + breastDescript(0) + " tingle strongly, growing disturbingly large.");
                  }
                  if(breastRows.length == 1)
                  {
                     this.outputText("You drop to your knees from a massive change in your center of gravity.  The tingling in your " + breastDescript(0) + " intensifies as they continue to grow at an obscene rate.");
                  }
               }
               if(biggestTitSize() >= 8.5 && nippleLength < 2)
               {
                  this.outputText("  A tender ache starts at your " + nippleDescript(0) + "s as they grow to match your burgeoning breast-flesh.");
                  nippleLength = 2;
               }
               if(biggestTitSize() >= 7 && nippleLength < 1)
               {
                  this.outputText("  A tender ache starts at your " + nippleDescript(0) + "s as they grow to match your burgeoning breast-flesh.");
                  nippleLength = 1;
               }
               if(biggestTitSize() >= 5 && nippleLength < 0.75)
               {
                  this.outputText("  A tender ache starts at your " + nippleDescript(0) + "s as they grow to match your burgeoning breast-flesh.");
                  nippleLength = 0.75;
               }
               if(biggestTitSize() >= 3 && nippleLength < 0.5)
               {
                  this.outputText("  A tender ache starts at your " + nippleDescript(0) + "s as they grow to match your burgeoning breast-flesh.");
                  nippleLength = 0.5;
               }
            }
         }
      }
      
      override public function getAllMinStats() : Object
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         _loc1_ = 1;
         _loc2_ = 1;
         _loc3_ = 1;
         _loc4_ = 1;
         _loc5_ = 1;
         _loc6_ = 0;
         _loc7_ = 10;
         _loc8_ = -100;
         if(this.hasPerk(PerkLib.ArigeanKnowledge))
         {
            _loc4_ += 89;
         }
         if(this.gender > 0)
         {
            _loc6_ += 5;
         }
         if(this.armorName == "lusty maiden\'s armor")
         {
            if(_loc6_ < 50)
            {
               _loc6_ = 50;
            }
         }
         if(_loc6_ < this.minLust() * 2 / 3 && this.hasPerk(PerkLib.GargoylePure))
         {
            _loc6_ = this.minLust() * 2 / 3;
         }
         if(this.jewelryEffectId == JewelryLib.PURITY)
         {
            _loc6_ -= this.jewelryEffectMagnitude;
         }
         if(this.hasPerk(PerkLib.PurityBlessing))
         {
            _loc6_ -= 2;
         }
         if(this.hasPerk(PerkLib.HistoryReligious) || this.hasPerk(PerkLib.PastLifeReligious))
         {
            _loc6_ -= 2;
         }
         if(this.hasPerk(PerkLib.PewWarmer))
         {
            _loc6_ -= 2;
         }
         if(this.hasPerk(PerkLib.Acolyte))
         {
            _loc6_ -= 2;
         }
         if(this.hasPerk(PerkLib.Priest))
         {
            _loc6_ -= 2;
         }
         if(this.hasPerk(PerkLib.Pastor))
         {
            _loc6_ -= 2;
         }
         if(this.hasPerk(PerkLib.Saint))
         {
            _loc6_ -= 2;
         }
         if(this.hasPerk(PerkLib.Cardinal))
         {
            _loc6_ -= 2;
         }
         if(this.hasPerk(PerkLib.Pope))
         {
            _loc6_ -= 2;
         }
         if(this.hasPerk(PerkLib.GargoylePure))
         {
            _loc6_ = 5;
            _loc7_ = 5;
         }
         if(this.hasPerk(PerkLib.GargoyleCorrupted))
         {
            _loc7_ += 15;
         }
         if(this.isRace(Races.BEE))
         {
            _loc6_ += 20;
         }
         if(this.hasPerk(PerkLib.DemonicLethicite))
         {
            _loc8_ += 10;
            _loc6_ += 10;
         }
         if(this.hasPerk(PerkLib.ProductivityDrugs))
         {
            _loc6_ += this.perkv1(PerkLib.ProductivityDrugs);
            _loc8_ += 10;
         }
         if(this.jewelryName == "Ring of Libido")
         {
            _loc6_ += 5;
         }
         if(this.jewelryName2 == "Ring of Libido")
         {
            _loc6_ += 5;
         }
         if(this.jewelryName3 == "Ring of Libido")
         {
            _loc6_ += 5;
         }
         if(this.jewelryName4 == "Ring of Libido")
         {
            _loc6_ += 5;
         }
         if(this.jewelryName == "Ring of Sensitivity")
         {
            _loc7_ += 5;
         }
         if(this.jewelryName2 == "Ring of Sensitivity")
         {
            _loc7_ += 5;
         }
         if(this.jewelryName3 == "Ring of Sensitivity")
         {
            _loc7_ += 5;
         }
         if(this.jewelryName4 == "Ring of Sensitivity")
         {
            _loc7_ += 5;
         }
         if(this.hasPerk(PerkLib.GoblinoidBlood))
         {
            if(this.hasKeyItem("Drug injectors") >= 0)
            {
               _loc6_ += 25;
               _loc7_ += 5;
            }
            if(this.hasKeyItem("Improved Drug injectors") >= 0)
            {
               _loc6_ += 50;
               _loc7_ += 10;
            }
            if(this.hasKeyItem("Potent Drug injectors") >= 0)
            {
               _loc6_ += 75;
               _loc7_ += 15;
            }
            if(this.hasKeyItem("Power bracer") >= 0)
            {
               _loc7_ += 5;
            }
            if(this.hasKeyItem("Powboy") >= 0)
            {
               _loc7_ += 10;
            }
            if(this.hasKeyItem("M.G.S. bracer") >= 0)
            {
               _loc7_ += 15;
            }
         }
         if(hasPerk(PerkLib.Soulless) || hasPerk(PerkLib.Phylactery))
         {
            _loc8_ = 100;
         }
         if(hasPerk(PerkLib.HellfireCoat) || hasPerk(PerkLib.BlessingOfTheAncestorTree))
         {
            _loc8_ = 50;
         }
         if(this.hasStatusEffect(StatusEffects.DevilPurificationScar))
         {
            _loc8_ -= 100;
         }
         if(hasPerk(PerkLib.Phylactery) && hasPerk(PerkLib.SageMedicine))
         {
            _loc8_ = -100;
         }
         if(this.hasPerk(PerkLib.PurityElixir))
         {
            _loc8_ -= this.perkv1(PerkLib.PurityElixir) * 20;
         }
         if(hasPerk(PerkLib.Nightshade))
         {
            _loc8_ += 40;
         }
         if(this.racialScore(Races.ARIGEAN) >= 9)
         {
            _loc8_ += 5;
         }
         if(this.racialScore(Races.ARIGEAN) >= 16)
         {
            _loc8_ += 5;
         }
         if(this.racialScore(Races.ARIGEAN) >= 18)
         {
            _loc8_ += 15;
         }
         if(this.racialScore(Races.ARIGEAN) >= 20)
         {
            _loc8_ += 20;
         }
         if(this.racialScore(Races.ARIGEAN) >= 23)
         {
            _loc8_ += 20;
         }
         if(_loc6_ < 1)
         {
            _loc6_ = 1;
         }
         if(_loc8_ < -100)
         {
            _loc8_ = -100;
         }
         if(_loc8_ > 100)
         {
            _loc8_ = 100;
         }
         return {
            "str":_loc1_,
            "tou":_loc2_,
            "spe":_loc3_,
            "inte":_loc4_,
            "wis":_loc5_,
            "lib":_loc6_,
            "sens":_loc7_,
            "cor":_loc8_
         };
      }
      
      override public function minLust() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         _loc1_ = maxLust();
         _loc2_ = minLustStat.value + _loc1_ * minLustXStat.value;
         if(flags[kFLAGS.SHOULDRA_SLEEP_TIMER] <= -168 && flags[kFLAGS.URTA_QUEST_STATUS] != 0.75)
         {
            _loc2_ += Math.round(_loc1_ * 0.1);
            if(flags[kFLAGS.SHOULDRA_SLEEP_TIMER] <= -216)
            {
               _loc2_ += Math.round(_loc1_ * 0.15);
            }
         }
         if(tailType == Tail.MANTICORE_PUSSYTAIL && flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] <= 25)
         {
            if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 20)
            {
               _loc2_ += Math.round(_loc1_ * 0.05);
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 15)
            {
               _loc2_ += Math.round(_loc1_ * 0.1);
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 10)
            {
               _loc2_ += Math.round(_loc1_ * 0.15);
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 5)
            {
               _loc2_ += Math.round(_loc1_ * 0.2);
            }
            else
            {
               _loc2_ += Math.round(_loc1_ * 0.25);
            }
         }
         if(rearBody.type == RearBody.DISPLACER_TENTACLES && flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] <= 25)
         {
            if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 20)
            {
               _loc2_ += Math.round(_loc1_ * 0.05);
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 15)
            {
               _loc2_ += Math.round(_loc1_ * 0.1);
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 10)
            {
               _loc2_ += Math.round(_loc1_ * 0.15);
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 5)
            {
               _loc2_ += Math.round(_loc1_ * 0.2);
            }
            else
            {
               _loc2_ += Math.round(_loc1_ * 0.25);
            }
         }
         if(this.racialScore(Races.GREMLIN) >= 15)
         {
            _loc2_ += 30;
         }
         if(this.racialScore(Races.MYCONID) >= 16)
         {
            _loc2_ += 20;
         }
         if(this.hasStatusEffect(StatusEffects.TookSagittariusBanefulGreatBow) && this.statusEffectv2(StatusEffects.TookSagittariusBanefulGreatBow) > 0)
         {
            _loc2_ += _loc1_ * 0.1 * this.statusEffectv1(StatusEffects.TookSagittariusBanefulGreatBow);
            if(_loc2_ > Math.round(_loc1_ * 0.99))
            {
               _loc2_ = Math.round(_loc1_ * 0.99);
            }
         }
         if(hasPerk(PerkLib.HotNCold) && _loc2_ > Math.round(_loc1_ * 0.75))
         {
            _loc2_ = Math.round(_loc1_ * 0.75);
         }
         if(hasPerk(PerkLib.EndlessHunger))
         {
            _loc2_ += 30;
            if(perkv1(PerkLib.EndlessHunger) > 0)
            {
               _loc2_ += 10 * perkv1(PerkLib.EndlessHunger);
            }
         }
         return boundFloat(0,_loc2_,_loc1_);
      }
      
      public function listMinLustMultiBuffs() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(flags[kFLAGS.SHOULDRA_SLEEP_TIMER] <= -168 && flags[kFLAGS.URTA_QUEST_STATUS] != 0.75)
         {
            _loc1_ = 0.1;
            if(flags[kFLAGS.SHOULDRA_SLEEP_TIMER] <= -216)
            {
               _loc1_ = 0.25;
            }
            minLustXStat.addOrReplaceBuff("Shouldra",_loc1_,{"rate":Buff.RATE_ROUNDS});
         }
         if(tailType == Tail.MANTICORE_PUSSYTAIL && flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] <= 25)
         {
            if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 20)
            {
               _loc2_ = 0.05;
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 15)
            {
               _loc2_ = 0.1;
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 10)
            {
               _loc2_ = 0.15;
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 5)
            {
               _loc2_ = 0.2;
            }
            else
            {
               _loc2_ = 0.25;
            }
            minLustXStat.addOrReplaceBuff("Manticore thirst",_loc2_,{"rate":Buff.RATE_ROUNDS});
         }
         if(rearBody.type == RearBody.DISPLACER_TENTACLES && flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] <= 25)
         {
            if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 20)
            {
               _loc3_ = 0.05;
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 15)
            {
               _loc3_ = 0.1;
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 10)
            {
               _loc3_ = 0.15;
            }
            else if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 5)
            {
               _loc3_ = 0.2;
            }
            else
            {
               _loc3_ = 0.25;
            }
            minLustXStat.addOrReplaceBuff("Displacer thirst",_loc3_,{"rate":Buff.RATE_ROUNDS});
         }
         if(hasPerk(PerkLib.HotNCold))
         {
            minLustXStat.addOrReplaceBuff("Hot N Cold Cap",-0.25,{"rate":Buff.RATE_ROUNDS});
         }
      }
      
      public function maxToneCap() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 100;
         if(perkv1(IMutationsLib.OniMusculatureIM) >= 1)
         {
            _loc1_ += 10;
         }
         if(perkv1(IMutationsLib.OniMusculatureIM) >= 2)
         {
            _loc1_ += 20;
         }
         if(perkv1(IMutationsLib.OniMusculatureIM) >= 3)
         {
            _loc1_ += 30;
         }
         if(perkv1(IMutationsLib.OrcAdrenalGlandsIM) >= 2)
         {
            _loc1_ += 10;
         }
         if(perkv1(IMutationsLib.OrcAdrenalGlandsIM) >= 3)
         {
            _loc1_ += 10;
         }
         if(perkv1(IMutationsLib.OrcAdrenalGlandsIM) >= 4)
         {
            _loc1_ += 10;
         }
         if(perkv1(IMutationsLib.HumanMusculatureIM) >= 1 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 5;
         }
         if(perkv1(IMutationsLib.HumanMusculatureIM) >= 2 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 10;
         }
         if(perkv1(IMutationsLib.HumanMusculatureIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 15;
         }
         if(perkv1(IMutationsLib.HumanMusculatureIM) >= 4 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 20;
         }
         if(this.isRace(Races.TROLL))
         {
            _loc1_ += 20;
         }
         if(this.isRace(Races.GLACIAL_TROLL))
         {
            _loc1_ += 20;
         }
         return _loc1_;
      }
      
      public function maxThicknessCap() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 100;
         if(perkv1(IMutationsLib.PigBoarFatIM) >= 1)
         {
            _loc1_ += 10;
         }
         if(perkv1(IMutationsLib.PigBoarFatIM) >= 2)
         {
            _loc1_ += 20;
         }
         if(perkv1(IMutationsLib.PigBoarFatIM) >= 3)
         {
            _loc1_ += 30;
         }
         if(perkv1(IMutationsLib.WhaleFatIM) >= 2)
         {
            _loc1_ += 10;
         }
         if(perkv1(IMutationsLib.HumanFatIM) >= 1 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 5;
         }
         if(perkv1(IMutationsLib.HumanFatIM) >= 2 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 10;
         }
         if(perkv1(IMutationsLib.HumanFatIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 15;
         }
         if(perkv1(IMutationsLib.HumanFatIM) >= 4 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 20;
         }
         if(hasPerk(PerkLib.EndlessHunger))
         {
            _loc1_ = 40;
         }
         return _loc1_;
      }
      
      public function calcRacialBuffs(param1:Boolean = false) : Object
      {
         var _loc2_:Number = NaN;
         var _loc3_:BodyData = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Object = null;
         var _loc13_:Race = null;
         var _loc14_:Number = NaN;
         var _loc15_:RaceTier = null;
         _loc3_ = this.bodyData();
         _loc4_ = 0;
         _loc5_ = 0;
         _loc6_ = 0;
         _loc7_ = 0;
         _loc8_ = 0;
         _loc9_ = 0;
         _loc10_ = 0;
         _loc11_ = 0;
         _loc12_ = {};
         if(!param1)
         {
            this.updateRacialCache();
         }
         for each(_loc13_ in Races.AllEnabledRaces)
         {
            _loc15_ = _loc13_.tier(this.racialTierCached(_loc13_));
            if(Boolean(_loc15_) && _loc15_.hasBuffs())
            {
               StatUtils.mergeBuffObjects(_loc12_,_loc15_.buffs(_loc3_));
            }
         }
         _loc14_ = 0;
         if(hasCoatOfType(Skin.CHITIN))
         {
            _loc14_ += 2;
         }
         else if(hasCoatOfType(Skin.SCALES))
         {
            _loc14_ += 1;
         }
         if(hasPerk(PerkLib.ThickSkin))
         {
            _loc14_ += 1;
         }
         _loc2_ = perkv1(IMutationsLib.TrachealSystemIM);
         if(_loc2_ >= 4)
         {
            _loc6_ += 50 * _loc14_;
         }
         else if(_loc2_ >= 3)
         {
            _loc6_ += 30 * _loc14_;
         }
         else if(_loc2_ >= 2)
         {
            _loc6_ += 15 * _loc14_;
         }
         else if(_loc2_ >= 1)
         {
            _loc6_ += 5 * _loc14_;
         }
         if(hasPerk(PerkLib.Flexibility) && this.isAnyRaceCached(Races.CatlikeRaces))
         {
            _loc6_ += 10;
         }
         if(isNaga())
         {
            if(lowerBody == LowerBody.FROSTWYRM)
            {
               _loc4_ += 20;
               _loc5_ += 10;
            }
            else
            {
               _loc4_ += 15;
               _loc6_ += 15;
            }
         }
         if(isTaur())
         {
            _loc6_ += 20;
         }
         if(isDrider())
         {
            if(lowerBody == LowerBody.CANCER)
            {
               _loc4_ += 15;
               _loc6_ += 5;
               _loc5_ += 10;
            }
            else
            {
               _loc5_ += 15;
               _loc6_ += 15;
            }
         }
         if(isScylla())
         {
            _loc4_ += 30;
         }
         if(isKraken())
         {
            _loc4_ += 60;
            _loc11_ += 15;
         }
         if(lowerBody == LowerBody.CENTIPEDE)
         {
            _loc4_ += 15;
            _loc5_ += 5;
            _loc6_ += 10;
         }
         if(isAlraune())
         {
            _loc5_ += 15;
            _loc9_ += 15;
         }
         if(skin.hasRunicTattoo())
         {
            _loc5_ += 10;
            _loc9_ += 10;
         }
         _loc2_ = this.internalChimeraScore();
         if(_loc2_ >= 1 && !hasPerk(PerkLib.RacialParagon))
         {
            _loc10_ += 5 * _loc2_;
         }
         if(hasPerk(PerkLib.RacialParagon))
         {
            _loc10_ += level;
         }
         if(hasPerk(PerkLib.Apex))
         {
            _loc10_ += 2 * level;
         }
         if(hasPerk(PerkLib.AlphaAndOmega))
         {
            _loc10_ += 2 * level;
         }
         if(hasPerk(PerkLib.AscensionOneRaceToRuleThemAllX))
         {
            _loc10_ += 2 * perkv1(PerkLib.AscensionOneRaceToRuleThemAllX) * level;
         }
         if(hasPerk(PerkLib.AscensionTranshumanismSen))
         {
            _loc11_ += 16 * perkv1(PerkLib.AscensionTranshumanismSen);
         }
         if(hasKeyItem("GOBX Chemical") >= 0)
         {
            _loc7_ += 100;
            _loc9_ += 100;
            _loc11_ = Math.round(_loc11_ * 1.15);
         }
         if(hasKeyItem("GOBX Chemical Improved formula") >= 0)
         {
            _loc7_ += 200;
            _loc9_ += 200;
            _loc11_ = Math.round(_loc11_ * 1.3);
         }
         if(hasPerk(PerkLib.AbsorbNutrient))
         {
            if(perkv1(PerkLib.AbsorbNutrient) > 6)
            {
               _loc7_ = Math.round(_loc7_ * 1.5);
               _loc11_ = Math.round(_loc11_ * 3);
            }
            else if(perkv1(PerkLib.AbsorbNutrient) > 5)
            {
               _loc7_ = Math.round(_loc7_ * 1.4);
               _loc11_ = Math.round(_loc11_ * 2.75);
            }
            else if(perkv1(PerkLib.AbsorbNutrient) > 4)
            {
               _loc7_ = Math.round(_loc7_ * 1.3);
               _loc11_ = Math.round(_loc11_ * 2.5);
            }
            else if(perkv1(PerkLib.AbsorbNutrient) > 3)
            {
               _loc7_ = Math.round(_loc7_ * 1.2);
               _loc11_ = Math.round(_loc11_ * 2.25);
            }
            else if(perkv1(PerkLib.AbsorbNutrient) > 2)
            {
               _loc11_ = Math.round(_loc11_ * 2);
            }
            else if(perkv1(PerkLib.AbsorbNutrient) > 1)
            {
               _loc7_ = Math.round(_loc7_ * 0.75);
               _loc11_ = Math.round(_loc11_ * 1.75);
            }
            else if(perkv1(PerkLib.AbsorbNutrient) > 0)
            {
               _loc7_ = Math.round(_loc7_ * 0.5);
               _loc11_ = Math.round(_loc11_ * 1.5);
            }
            else
            {
               _loc7_ *= 0;
            }
         }
         StatUtils.mergeBuffObjects(_loc12_,{
            "str.mult":(_loc4_ + _loc10_) / 100,
            "tou.mult":(_loc5_ + _loc10_) / 100,
            "spe.mult":(_loc6_ + _loc10_) / 100,
            "int.mult":(_loc7_ + _loc10_) / 100,
            "wis.mult":(_loc8_ + _loc10_) / 100,
            "lib.mult":(_loc9_ + _loc10_) / 100,
            "sens":_loc11_
         });
         return _loc12_;
      }
      
      public function updateRacialParagon(param1:Race) : void
      {
         if(!hasPerk(PerkLib.RacialParagon))
         {
            return;
         }
         flags[kFLAGS.APEX_SELECTED_RACE] = param1.id;
      }
      
      public function updateRacialAndPerkBuffs() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Object = null;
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
         if(this.needToUpdateRacialCache())
         {
            this.updateRacialCache();
         }
         if(statStore.hasBuff("Titanic Strength"))
         {
            statStore.removeBuffs("Titanic Strength");
         }
         if(statStore.hasBuff("Condensed Power"))
         {
            statStore.removeBuffs("Condensed Power");
         }
         if(statStore.hasBuff("Dracoforce"))
         {
            statStore.removeBuffs("Dracoforce");
         }
         if(statStore.hasBuff("Gentle Giant"))
         {
            statStore.removeBuffs("Gentle Giant");
         }
         if(statStore.hasBuff("Exanimation"))
         {
            statStore.removeBuffs("Exanimation");
         }
         if(statStore.hasBuff("Lusty Strength"))
         {
            statStore.removeBuffs("Lusty Strength");
         }
         if(statStore.hasBuff("Sanguine Strength"))
         {
            statStore.removeBuffs("Sanguine Strength");
         }
         if(statStore.hasBuff("Photosynthesis"))
         {
            statStore.removeBuffs("Photosynthesis");
         }
         if(statStore.hasBuff("Wyrm Musculature"))
         {
            statStore.removeBuffs("Wyrm Musculature");
         }
         _loc1_ = str;
         _loc2_ = tou;
         _loc3_ = spe;
         _loc4_ = inte;
         _loc5_ = wis;
         _loc6_ = lib;
         if(tallness >= 108 && hasPerk(PerkLib.TitanicStrength))
         {
            _loc9_ = Math.round(0.01 * _loc1_ * effectiveTallness);
            statStore.replaceBuffObject({"str":_loc9_},"Titanic Strength",{"text":"Titanic Strength"});
         }
         if(tallness <= 72 && hasPerk(PerkLib.CondensedPower))
         {
            _loc10_ = Math.round(0.01 * _loc1_ * (132 - tallness) * (effectiveTallness / tallness));
            statStore.replaceBuffObject({"str":_loc10_},"Condensed Power",{"text":"Condensed Power"});
         }
         if(tallness <= 72 && hasPerk(PerkLib.SmallCaster))
         {
            statStore.replaceBuffObject({"spellpower":0.01 * (132 - tallness) * (effectiveTallness / tallness)},"Small Caster",{"text":"Small Caster"});
         }
         if((tallness > 72 || !hasPerk(PerkLib.SmallCaster)) && statStore.hasBuff("Small Caster"))
         {
            statStore.removeBuffs("Small Caster");
         }
         if(statStore.hasBuff("Small frame"))
         {
            statStore.removeBuffs("Small frame");
         }
         if(hasPerk(PerkLib.HarpyQueen) && (this.isRaceCached(Races.HARPY,1) || this.isRaceCached(Races.PHOENIX,1) || this.isRaceCached(Races.THUNDERBIRD,1)))
         {
            statStore.replaceBuffObject({
               "tou.mult":SophieFollowerScene.HarpyKids,
               "spe.mult":SophieFollowerScene.HarpyKids,
               "lib.mult":SophieFollowerScene.HarpyKids
            },"Harpy Queen",{"text":"Your motherly love for and from your many harpy childrens grants you incredible strength."});
         }
         if(!this.isRaceCached(Races.HARPY,1) && !this.isRaceCached(Races.PHOENIX,1) && !this.isRaceCached(Races.THUNDERBIRD,1))
         {
            statStore.removeBuffs("Harpy Queen");
         }
         if(hasPerk(PerkLib.DeathlyPower))
         {
            if(statStore.hasBuff("Deathly power"))
            {
               statStore.removeBuffs("Deathly power");
            }
            statStore.replaceBuffObject({"int":wis},"Deathly power",{"text":"Deathly power"});
         }
         if(!hasPerk(PerkLib.DeathlyPower) && statStore.hasBuff("Deathly power"))
         {
            statStore.removeBuffs("Deathly power");
         }
         if(hasPerk(PerkLib.Dracoforce))
         {
            _loc11_ = Math.round(_loc1_ / 2);
            _loc12_ = Math.round(_loc2_ / 2);
            statStore.replaceBuffObject({
               "str":_loc11_,
               "tou":_loc12_
            },"Dracoforce",{"text":"Dracoforce"});
         }
         if((hasPerk(PerkLib.EmptyVessel) || hasPerk(PerkLib.SpiritualHunger)) && this.hunger >= Math.round(maxHunger() * 0.7))
         {
            statStore.replaceBuffObject({
               "str":Math.round(_loc1_ * 0.2),
               "tou":Math.round(_loc2_ * 0.2),
               "spe":Math.round(_loc3_ * 0.2),
               "int":Math.round(_loc4_ * 0.2),
               "wis":Math.round(_loc5_ * 0.2),
               "lib":Math.round(_loc6_ * 0.2)
            },"Exanimation",{"text":"Exanimation"});
         }
         if(hasPerk(PerkLib.GentleGiant))
         {
            _loc13_ = Math.round(_loc1_ / 4);
            _loc14_ = Math.round(_loc4_ / 4);
            statStore.replaceBuffObject({
               "str":_loc13_,
               "int":-_loc14_
            },"Gentle Giant",{"text":"Gentle Giant"});
         }
         if(hasPerk(PerkLib.CovenantOfTheSpirits))
         {
            statStore.replaceBuffObject({"spe":0.01 * Math.round(inte / 2)},"Covenant of the spirits",{"text":"Covenant of the spirits"});
         }
         if(!hasPerk(PerkLib.CovenantOfTheSpirits) && statStore.hasBuff("Covenant of the spirits"))
         {
            statStore.removeBuffs("Covenant of the spirits");
         }
         if(hasPerk(PerkLib.Enigma))
         {
            statStore.replaceBuffObject({
               "str.mult":Math.round(intStat.mult.value / 2 + wisStat.mult.value / 2),
               "tou.mult":Math.round(intStat.mult.value / 2 + wisStat.mult.value / 2)
            },"Enigma",{"text":"Enigma"});
         }
         if(!hasPerk(PerkLib.Enigma) && statStore.hasBuff("Enigma"))
         {
            statStore.removeBuffs("Enigma");
         }
         if(hasPerk(PerkLib.LionHeart))
         {
            statStore.replaceBuffObject({"str.mult":Math.round(speStat.mult.value / 2)},"Lion Heart",{"text":"Lion Heart"});
         }
         if(!hasPerk(PerkLib.LionHeart) && statStore.hasBuff("Lion Heart"))
         {
            statStore.removeBuffs("Lion Heart");
         }
         if(hasPerk(PerkLib.EquineStrength))
         {
            statStore.replaceBuffObject({"str.mult":Math.round((speStat.mult.value + libStat.mult.value) / 4)},"Equine Strength",{"text":"Equine Strength"});
         }
         if(!hasPerk(PerkLib.EquineStrength) && statStore.hasBuff("Equine Strength"))
         {
            statStore.removeBuffs("Equine Strength");
         }
         if(hasPerk(PerkLib.LaquineMight))
         {
            statStore.replaceBuffObject({"str.mult":Math.round(libStat.mult.value * 0.75)},"Laquine Might",{"text":"Laquine Might"});
         }
         if(!hasPerk(PerkLib.LaquineMight) && statStore.hasBuff("Laquine Might"))
         {
            statStore.removeBuffs("Laquine Might");
         }
         if(hasPerk(PerkLib.WisdomoftheAges))
         {
            statStore.replaceBuffObject({
               "str.mult":Math.round(intStat.mult.value / 2 + wisStat.mult.value / 2),
               "tou.mult":Math.round(intStat.mult.value / 2 + wisStat.mult.value / 2)
            },"Wisdom of the Ages",{"text":"Wisdom of the Ages"});
         }
         if(!hasPerk(PerkLib.WisdomoftheAges) && statStore.hasBuff("Wisdom of the Ages"))
         {
            statStore.removeBuffs("Wisdom of the Ages");
         }
         if(hasPerk(PerkLib.LustyStrength))
         {
            statStore.replaceBuffObject({
               "tou":lib,
               "lib":_loc1_
            },"Lusty Strength",{"text":"Lusty Strength"});
         }
         if(hasPerk(PerkLib.DeathPriest))
         {
            statStore.replaceBuffObject({"int.mult":Math.round(wisStat.mult.value)},"Death Priest",{"text":"Death Priest"});
         }
         if(!hasPerk(PerkLib.DeathPriest) && statStore.hasBuff("Death Priest"))
         {
            statStore.removeBuffs("Death Priest");
         }
         if(hasPerk(PerkLib.LustingWarrior) && (inHeat || inRut))
         {
            statStore.replaceBuffObject({"str.mult":Math.round(libStat.mult.value)},"Lusting Warrior",{"text":"Lusting Warrior"});
         }
         if(!hasPerk(PerkLib.LustingWarrior) && !inHeat && !inRut && statStore.hasBuff("Lusting Warrior"))
         {
            statStore.removeBuffs("Lusting Warrior");
         }
         if(hasMutation(IMutationsLib.BlazingHeartIM) && perkv1(IMutationsLib.BlazingHeartIM) >= 2 && (hasStatusEffect(StatusEffects.Heat) || hasStatusEffect(StatusEffects.Rut)))
         {
            statStore.replaceBuffObject({"str.mult":Math.round(libStat.mult.value / 10)},"Blazing Heart",{"text":"Blazing Heart"});
         }
         if(hasMutation(IMutationsLib.BlazingHeartIM) && perkv1(IMutationsLib.BlazingHeartIM) >= 2 && !hasStatusEffect(StatusEffects.Heat) && !hasStatusEffect(StatusEffects.Rut) && statStore.hasBuff("Blazing Heart"))
         {
            statStore.removeBuffs("Blazing Heart");
         }
         if(hasPerk(PerkLib.AvatorOfCorruption) && this.isRaceCached(Races.UNICORN,2))
         {
            statStore.replaceBuffObject({"lib.mult":Math.round(intStat.mult.value / 2)},"Avatar Of Corruption",{"text":"Avatar Of Corruption"});
         }
         if((!hasPerk(PerkLib.AvatorOfCorruption) || !this.isRaceCached(Races.UNICORN,2)) && statStore.hasBuff("Avatar Of Corruption"))
         {
            statStore.removeBuffs("Avatar Of Corruption");
         }
         if(hasPerk(PerkLib.AvatorOfPurity) && this.isRaceCached(Races.UNICORN,2))
         {
            statStore.replaceBuffObject({"wis.mult":Math.round(intStat.mult.value / 2)},"Avatar Of Purity",{"text":"Avatar Of Purity"});
         }
         if((!hasPerk(PerkLib.AvatorOfPurity) || !this.isRaceCached(Races.UNICORN,2)) && statStore.hasBuff("Avatar Of Purity"))
         {
            statStore.removeBuffs("Avatar Of Purity");
         }
         if(hasPerk(PerkLib.StrengthOfStone))
         {
            statStore.replaceBuffObject({"str.mult":0.01 * Math.round(_loc2_ / 2)},"Strength of stone",{"text":"Strength of stone"});
         }
         if(!hasPerk(PerkLib.StrengthOfStone) && statStore.hasBuff("Strength of stone"))
         {
            statStore.removeBuffs("Strength of stone");
         }
         if(hasPerk(PerkLib.PsionicEmpowerment))
         {
            statStore.replaceBuffObject({"int.mult":0.05 * Mindbreaker.MindBreakerFullConvert},"Psionic Empowerment",{"text":"Psionic Empowerment"});
         }
         if(this.isGoblinoid() && hasMutation(IMutationsLib.GoblinOvariesIM) && perkv1(IMutationsLib.GoblinOvariesIM) >= 4)
         {
            statStore.replaceBuffObject({"lib.mult":totalFertility() * 0.01},"Goblin Ovaries bonus",{"text":"Goblin Ovaries bonus"});
         }
         if(this.isGoblinoid() && hasMutation(IMutationsLib.GoblinOvariesIM) && perkv1(IMutationsLib.GoblinOvariesIM) >= 4 && statStore.hasBuff("Goblin Ovaries bonus"))
         {
            statStore.removeBuffs("Goblin Ovaries bonus");
         }
         _loc7_ = 0;
         if(hasPerk(PerkLib.BullStrength))
         {
            if(this.isRaceCached(Races.COW,2))
            {
               _loc7_ = this.lactationQ() * 0.001;
            }
            if(this.isRaceCached(Races.MINOTAUR,2))
            {
               _loc7_ = cumCapacity() * 0.001;
            }
            if(_loc7_ > 0.5)
            {
               _loc7_ = 0.5;
            }
            statStore.replaceBuffObject({"str.mult":Math.round(strStat.mult.value * _loc7_)},"Bull Strength",{"text":"Bull Strength"});
         }
         if(!hasPerk(PerkLib.BullStrength) && statStore.hasBuff("Bull Strength"))
         {
            statStore.removeBuffs("Bull Strength");
         }
         if(hasPerk(PerkLib.UnnaturalStrength))
         {
            if(flags[kFLAGS.HUNGER_ENABLED] > 0)
            {
               _loc7_ = this.hunger / maxHunger() * 0.01;
            }
            else
            {
               _loc7_ = lust / maxLust() * 0.01;
            }
            statStore.replaceBuffObject({"str.mult":Math.round(_loc7_)},"Unnatural Strength",{"text":"Unnatural Strength"});
         }
         if(!hasPerk(PerkLib.UnnaturalStrength) && statStore.hasBuff("Unnatural Strength"))
         {
            statStore.removeBuffs("Unnatural Strength");
         }
         if(hasPerk(PerkLib.AbsoluteStrength) && wrath > wrath100 * 0.5)
         {
            _loc7_ = 0.25;
            if(wrath > wrath100 * 0.6)
            {
               _loc7_ += 0.05;
            }
            if(wrath > wrath100 * 0.7)
            {
               _loc7_ += 0.05;
            }
            if(wrath > wrath100 * 0.8)
            {
               _loc7_ += 0.05;
            }
            if(wrath > wrath100 * 0.9)
            {
               _loc7_ += 0.05;
            }
            if(wrath > wrath100)
            {
               _loc7_ += 0.05;
            }
            if(wrath > wrath100 * 1.1)
            {
               _loc7_ += 0.05;
            }
            if(wrath > wrath100 * 1.2)
            {
               _loc7_ += 0.05;
            }
            if(wrath > wrath100 * 1.3)
            {
               _loc7_ += 0.05;
            }
            if(wrath > wrath100 * 1.4)
            {
               _loc7_ += 0.05;
            }
            statStore.replaceBuffObject({"str.mult":Math.round(_loc7_)},"Absolute Strength",{"text":"Absolute Strength"});
         }
         if(!hasPerk(PerkLib.AbsoluteStrength) && statStore.hasBuff("Absolute Strength"))
         {
            statStore.removeBuffs("Absolute Strength");
         }
         if(hasPerk(PerkLib.SpiritualAlignment))
         {
            statStore.replaceBuffObject({"sens":wis},"Spiritual Alignment",{"text":"Spiritual Alignment"});
         }
         if(hasPerk(PerkLib.MentalAttunement))
         {
            statStore.replaceBuffObject({"sens":inte},"Mental Attunement",{"text":"Mental Attunement"});
         }
         if(statStore.hasBuff("Sagittarius Focus"))
         {
            statStore.replaceBuffObject({
               "wis.mult":0.01 * Math.round(lib / 2),
               "int.mult":0.01 * Math.round(lib / 2)
            },"Sagittarius Focus",{"text":"Sagittarius Focus"});
         }
         if(hasPerk(PerkLib.StrengthenBody))
         {
            _loc15_ = perkv1(PerkLib.StrengthenBody);
            statStore.replaceBuffObject({
               "str.mult":0.05 * _loc15_,
               "spe.mult":0.05 * _loc15_,
               "tou.mult":0.05 * _loc15_
            },"Strengthen body",{"text":"Strengthen body"});
         }
         if(hasPerk(PerkLib.StrengthenMagic))
         {
            _loc16_ = perkv1(PerkLib.StrengthenMagic);
            statStore.replaceBuffObject({
               "int.mult":0.05 * _loc16_,
               "wis.mult":0.05 * _loc16_,
               "lib.mult":0.05 * _loc16_
            },"Strengthen magic",{"text":"Strengthen magic"});
         }
         if(hasPerk(PerkLib.SoulDrain))
         {
            _loc17_ = perkv1(PerkLib.SoulDrain);
            statStore.replaceBuffObject({
               "str.mult":0.01 * _loc17_,
               "spe.mult":0.01 * _loc17_,
               "int.mult":0.01 * _loc17_,
               "wis.mult":0.01 * _loc17_,
               "lib.mult":0.01 * _loc17_
            },"Soul drain",{"text":"Soul drain"});
         }
         if(!hasPerk(PerkLib.SoulDrain) && statStore.hasBuff("Soul drain"))
         {
            statStore.removeBuffs("Soul drain");
         }
         if(hasStatusEffect(StatusEffects.PhylacteryEnchantment8))
         {
            statStore.replaceBuffObject({"lib.mult":Math.round(intStat.mult.value / 2)},"Mind rune Imbuement",{"text":"Mind rune Imbuement"});
         }
         if(!hasStatusEffect(StatusEffects.PhylacteryEnchantment8) && statStore.hasBuff("Mind rune Imbuement"))
         {
            statStore.removeBuffs("Mind rune Imbuement");
         }
         if(hasStatusEffect(StatusEffects.PhylacteryEnchantment9))
         {
            statStore.replaceBuffObject({"lib.mult":Math.round(wisStat.mult.value / 2)},"Soul rune Imbuement",{"text":"Soul rune Imbuement"});
         }
         if(!hasStatusEffect(StatusEffects.PhylacteryEnchantment9) && statStore.hasBuff("Soul rune Imbuement"))
         {
            statStore.removeBuffs("Soul rune Imbuement");
         }
         if(hasStatusEffect(StatusEffects.PhylacteryEnchantment10))
         {
            statStore.replaceBuffObject({
               "str.mult":Math.round(libStat.mult.value / 2),
               "spe.mult":Math.round(libStat.mult.value / 2)
            },"Body rune Imbuement",{"text":"Body rune Imbuement"});
         }
         if(!hasStatusEffect(StatusEffects.PhylacteryEnchantment10) && statStore.hasBuff("Body rune Imbuement"))
         {
            statStore.removeBuffs("Body rune Imbuement");
         }
         if(hasStatusEffect(StatusEffects.SanguineStrength))
         {
            _loc18_ = Math.round(_loc1_ * 0.8);
            statStore.replaceBuffObject({"str":_loc18_},"Sanguine Strength",{"text":"Sanguine Strength"});
         }
         if(hasStatusEffect(StatusEffects.Photosynthesis))
         {
            _loc19_ = tou;
            statStore.replaceBuffObject({"tou":_loc19_},"Photosynthesis",{"text":"Photosynthesis"});
         }
         if(hasStatusEffect(StatusEffects.UndeadMetabolism))
         {
            _loc20_ = statusEffectv1(StatusEffects.UndeadMetabolism);
            statStore.replaceBuffObject({"lib.multi":_loc20_},"Undead Metabolism",{"text":"Undead Metabolism"});
         }
         if(perkv1(IMutationsLib.WyrmMusculatureIM) >= 1)
         {
            _loc21_ = Math.round(str * 0.05 * perkv1(IMutationsLib.WyrmMusculatureIM));
            _loc22_ = Math.round(inte * 0.05 * perkv1(IMutationsLib.WyrmMusculatureIM));
            statStore.replaceBuffObject({
               "str":_loc21_,
               "int":-_loc22_
            },"Wyrm Musculature",{"text":"Wyrm Musculature"});
         }
         _loc8_ = this.calcRacialBuffs(true);
         statStore.removeBuffs("Racials");
         statStore.replaceBuffObject(_loc8_,"Racials",{"text":"Racials"});
      }
      
      public function removeAllRacialMutation() : void
      {
         var _loc1_:IMutationPerkType = null;
         this.updateRacialCacheIfNeeded();
         this.PermTFTrueMutations();
         for each(_loc1_ in IMutationsLib.mutationsArray(""))
         {
            if(hasPerk(_loc1_) && !_loc1_.trueMutation)
            {
               removePerk(_loc1_);
            }
         }
         if(hasPerk(PerkLib.ChimericalBodyInitialStage))
         {
            removePerk(PerkLib.ChimericalBodyInitialStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiBasicStage))
         {
            removePerk(PerkLib.ChimericalBodySemiBasicStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodyBasicStage))
         {
            removePerk(PerkLib.ChimericalBodyBasicStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiImprovedStage))
         {
            removePerk(PerkLib.ChimericalBodySemiImprovedStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodyImprovedStage))
         {
            removePerk(PerkLib.ChimericalBodyImprovedStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiAdvancedStage))
         {
            removePerk(PerkLib.ChimericalBodySemiAdvancedStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodyAdvancedStage))
         {
            removePerk(PerkLib.ChimericalBodyAdvancedStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiSuperiorStage))
         {
            removePerk(PerkLib.ChimericalBodySemiSuperiorStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodySuperiorStage))
         {
            removePerk(PerkLib.ChimericalBodySuperiorStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiPeerlessStage))
         {
            removePerk(PerkLib.ChimericalBodySemiPeerlessStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodyPeerlessStage))
         {
            removePerk(PerkLib.ChimericalBodyPeerlessStage);
            this.perkPoints += 1;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiEpicStage))
         {
            removePerk(PerkLib.ChimericalBodySemiEpicStage);
            this.perkPoints += 1;
         }
      }
      
      public function PermTFTrueMutations() : void
      {
         var _loc1_:IMutationPerkType = null;
         for each(_loc1_ in IMutationsLib.mutationsArray(""))
         {
            if(_loc1_.trueMutation)
            {
               _loc1_.pReqs(0);
               if(_loc1_.available(this))
               {
                  curry(_loc1_.acquireMutation,this,"none",Math.min(int(this.level / 30) + 1),_loc1_.maxLvl);
                  this.setPerkValue(_loc1_,3,1);
               }
            }
         }
      }
      
      public function requiredXP() : int
      {
         return requiredXPAt(level);
      }
      
      public function canLevelUpOrRestore() : Boolean
      {
         return XP >= this.requiredXP() && (level < game.levelCap || negativeLevel > 0);
      }
      
      public function minotaurAddicted() : Boolean
      {
         return !hasPerk(PerkLib.MinotaurCumResistance) && !hasPerk(PerkLib.ManticoreCumAddict) && !this.fiendishMetabolismNFER() && !this.undeadMetabolismNFER() && (hasPerk(PerkLib.MinotaurCumAddict) || flags[kFLAGS.MINOTAUR_CUM_ADDICTION_STATE] >= 1);
      }
      
      public function minotaurNeed() : Boolean
      {
         return !hasPerk(PerkLib.MinotaurCumResistance) && !hasPerk(PerkLib.ManticoreCumAddict) && !this.fiendishMetabolismNFER() && !this.undeadMetabolismNFER() && flags[kFLAGS.MINOTAUR_CUM_ADDICTION_STATE] > 1;
      }
      
      public function clearStatuses(param1:Boolean) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc2_ = HP / maxHP();
         this.resetCooldowns();
         this.resetDurations();
         if(hasStatusEffect(StatusEffects.DriderIncubusVenom))
         {
            removeStatusEffect(StatusEffects.DriderIncubusVenom);
            CoC.instance.mainViewManager.showStatUp("str");
         }
         if(CoC.instance.monster.hasStatusEffect(StatusEffects.Sandstorm))
         {
            CoC.instance.monster.removeStatusEffect(StatusEffects.Sandstorm);
         }
         if(hasStatusEffect(StatusEffects.Berzerking))
         {
            removeStatusEffect(StatusEffects.Berzerking);
         }
         if(hasStatusEffect(StatusEffects.Lustzerking))
         {
            removeStatusEffect(StatusEffects.Lustzerking);
         }
         if(hasStatusEffect(StatusEffects.TechOverdrive))
         {
            removeStatusEffect(StatusEffects.TechOverdrive);
         }
         if(hasStatusEffect(StatusEffects.AutomataOverdrive))
         {
            removeStatusEffect(StatusEffects.AutomataOverdrive);
         }
         if(hasStatusEffect(StatusEffects.TooAngryTooDie))
         {
            removeStatusEffect(StatusEffects.TooAngryTooDie);
         }
         if(hasStatusEffect(StatusEffects.EverywhereAndNowhere))
         {
            removeStatusEffect(StatusEffects.EverywhereAndNowhere);
         }
         if(hasStatusEffect(StatusEffects.ShadowTeleport))
         {
            removeStatusEffect(StatusEffects.ShadowTeleport);
         }
         if(hasStatusEffect(StatusEffects.Displacement))
         {
            removeStatusEffect(StatusEffects.Displacement);
         }
         if(hasStatusEffect(StatusEffects.BlazingBattleSpirit))
         {
            removeStatusEffect(StatusEffects.BlazingBattleSpirit);
         }
         if(hasStatusEffect(StatusEffects.Cauterize))
         {
            removeStatusEffect(StatusEffects.Cauterize);
         }
         if(hasStatusEffect(StatusEffects.WinterClaw))
         {
            removeStatusEffect(StatusEffects.WinterClaw);
         }
         if(CoC.instance.monster.hasStatusEffect(StatusEffects.TailWhip))
         {
            CoC.instance.monster.removeStatusEffect(StatusEffects.TailWhip);
         }
         if(hasStatusEffect(StatusEffects.Flying))
         {
            removeStatusEffect(StatusEffects.Flying);
            if(hasStatusEffect(StatusEffects.FlyingNoStun))
            {
               removeStatusEffect(StatusEffects.FlyingNoStun);
               removePerk(PerkLib.Resolute);
            }
         }
         if(hasStatusEffect(StatusEffects.FlyingDisabled))
         {
            removeStatusEffect(StatusEffects.FlyingDisabled);
         }
         if(statStore.hasBuff("Might"))
         {
            statStore.removeBuffs("Might");
            removeStatusEffect(StatusEffects.Minimise);
         }
         if(hasStatusEffect(StatusEffects.Minimise))
         {
            statStore.removeBuffs("Minimise");
            removeStatusEffect(StatusEffects.Minimise);
         }
         if(hasStatusEffect(StatusEffects.UnderwaterCombatBoost))
         {
            statStore.removeBuffs("UnderwaterCombatBoost");
            removeStatusEffect(StatusEffects.UnderwaterCombatBoost);
         }
         if(hasStatusEffect(StatusEffects.UnderwaterAndIgnis))
         {
            removeStatusEffect(StatusEffects.UnderwaterAndIgnis);
         }
         if(hasStatusEffect(StatusEffects.EzekielCurse) && EvangelineFollower.EvangelineAffectionMeter >= 3 && hasPerk(PerkLib.EzekielBlessing))
         {
            removeStatusEffect(StatusEffects.EzekielCurse);
         }
         if(hasStatusEffect(StatusEffects.DragonQuadElementBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 3 || perkv1(IMutationsLib.DrakeLungsIM) >= 1 && hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonQuadElementBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonAcidBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonAcidBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonBlackIceBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonBlackIceBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonDarknessBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonDarknessBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonFireBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonFireBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonIceBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonIceBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonLightningBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonLightningBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonPoisonBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonPoisonBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonWaterBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonWaterBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonFaerieBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonFaerieBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonPoisonousSapBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonPoisonousSapBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.DragonRoyalBreathCooldown) && (perkv1(IMutationsLib.DrakeLungsIM) >= 1 || hasPerk(PerkLib.BoomingVoice)))
         {
            removeStatusEffect(StatusEffects.DragonRoyalBreathCooldown);
         }
         if(hasStatusEffect(StatusEffects.HeroBane))
         {
            removeStatusEffect(StatusEffects.HeroBane);
         }
         if(hasStatusEffect(StatusEffects.PlayerRegenerate))
         {
            removeStatusEffect(StatusEffects.PlayerRegenerate);
         }
         if(hasStatusEffect(StatusEffects.Disarmed))
         {
            removeStatusEffect(StatusEffects.Disarmed);
            if(this.weapon.isNothing)
            {
               this.setWeapon(ItemType.lookupItem(flags[kFLAGS.PLAYER_DISARMED_WEAPON_ID]) as Weapon);
            }
            else
            {
               flags[kFLAGS.BONUS_ITEM_AFTER_COMBAT_ID] = flags[kFLAGS.PLAYER_DISARMED_WEAPON_ID];
            }
            flags[kFLAGS.PLAYER_DISARMED_WEAPON_ID] = 0;
         }
         if(hasStatusEffect(StatusEffects.DriderIncubusVenom))
         {
            removeStatusEffect(StatusEffects.DriderIncubusVenom);
         }
         if(hasStatusEffect(StatusEffects.Terrorize))
         {
            removeStatusEffect(StatusEffects.Terrorize);
         }
         if(hasStatusEffect(StatusEffects.Straddle))
         {
            removeStatusEffect(StatusEffects.Straddle);
         }
         if(hasStatusEffect(StatusEffects.QueenBind))
         {
            removeStatusEffect(StatusEffects.QueenBind);
         }
         if(hasStatusEffect(StatusEffects.KitsuneTailTangle))
         {
            removeStatusEffect(StatusEffects.KitsuneTailTangle);
         }
         if(hasStatusEffect(StatusEffects.MinotaurEntangled))
         {
            removeStatusEffect(StatusEffects.MinotaurEntangled);
         }
         if(hasStatusEffect(StatusEffects.LadyRafflesiaGrab))
         {
            removeStatusEffect(StatusEffects.LadyRafflesiaGrab);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerAlvina) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerAlvina,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerAmily) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerAmily,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerAurora) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerAurora,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerAyane) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerAyane,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerDiana) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerDiana,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerDiva) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerDiva,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerEcihtel) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerEcihtel,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerEtna) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerEtna,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerExcellia) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerExcellia,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerGalia) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerGalia,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerGVampServ) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerGVampServ,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerKiha) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerKiha,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerMidoka) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerMidoka,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerMitzi) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerMitzi,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerNadia) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerNadia,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerNeisa) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerNeisa,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerSiegweird) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerSiegweird,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerStella) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerStella,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerSythril) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerSythril,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerTyrantia) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerTyrantia,4,-1);
         }
         if(statusEffectv4(StatusEffects.CombatFollowerZenji) > 0)
         {
            addStatusValue(StatusEffects.CombatFollowerZenji,4,-1);
         }
         _loc3_ = statusEffects.slice();
         _loc4_ = int(_loc3_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            if(statusEffects.indexOf(_loc3_[_loc5_]) >= 0)
            {
               _loc3_[_loc5_].onCombatEnd();
            }
            _loc5_++;
         }
         statStore.removeCombatRoundTrackingBuffs();
         HP = _loc2_ * maxHP();
      }
      
      public function consumeItem(param1:ItemType, param2:int = 1) : Boolean
      {
         var _loc3_:ItemSlotClass = null;
         if(!this.hasItem(param1,param2))
         {
            CoC_Settings.error("ERROR: consumeItem attempting to find " + param2 + " item" + (param2 > 1 ? "s" : "") + " to remove when the player has " + this.itemCount(param1) + ".");
            return false;
         }
         while(param2 > 0)
         {
            _loc3_ = this.getLowestSlot(param1);
            if(_loc3_.quantity > param2)
            {
               _loc3_.quantity -= param2;
               param2 = 0;
            }
            else
            {
               param2 -= _loc3_.quantity;
               _loc3_.emptySlot();
            }
         }
         return true;
      }
      
      public function itemSlotCount() : int
      {
         var _loc1_:int = 0;
         var _loc2_:ItemSlotClass = null;
         _loc1_ = 0;
         for each(_loc2_ in this.itemSlots)
         {
            if(_loc2_.unlocked)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public function getLowestSlot(param1:ItemType) : ItemSlotClass
      {
         var _loc2_:ItemSlotClass = null;
         var _loc3_:ItemSlotClass = null;
         _loc2_ = null;
         for each(_loc3_ in this.itemSlots)
         {
            if(_loc3_.itype == param1)
            {
               if(_loc2_ == null || _loc3_.quantity < _loc2_.quantity)
               {
                  _loc2_ = _loc3_;
               }
            }
         }
         return _loc2_;
      }
      
      public function hasItem(param1:ItemType, param2:int = 1, param3:Boolean = false) : Boolean
      {
         return this.itemCount(param1,param3) >= param2;
      }
      
      public function itemCount(param1:ItemType, param2:Boolean = false) : int
      {
         var _loc3_:int = 0;
         var _loc4_:ItemSlotClass = null;
         _loc3_ = 0;
         for each(_loc4_ in this.itemSlots)
         {
            if(_loc4_.itype == param1)
            {
               _loc3_ += _loc4_.quantity;
            }
         }
         if(param2)
         {
            for each(_loc4_ in SceneLib.inventory.pearlStorageSlice())
            {
               if(_loc4_.itype == param1)
               {
                  _loc3_ += _loc4_.quantity;
               }
            }
            _loc3_ += AdventurerGuild.lootBag.itemCount(param1);
         }
         return _loc3_;
      }
      
      public function hasLegendaryItem() : Boolean
      {
         var _loc1_:ItemSlotClass = null;
         var _loc2_:ItemType = null;
         for each(_loc1_ in this.itemSlots)
         {
            if(_loc1_.itype.hasTag(ItemConstants.I_LEGENDARY))
            {
               return true;
            }
         }
         for each(_loc2_ in CoC.instance.weapons.Legendary())
         {
            for each(_loc1_ in this.itemSlots)
            {
               if(_loc1_.itype == _loc2_)
               {
                  return true;
               }
            }
         }
         for each(_loc2_ in CoC.instance.weaponsrange.Legendary())
         {
            for each(_loc1_ in this.itemSlots)
            {
               if(_loc1_.itype == _loc2_)
               {
                  return true;
               }
            }
         }
         for each(_loc2_ in CoC.instance.shields.Legendary())
         {
            for each(_loc1_ in this.itemSlots)
            {
               if(_loc1_.itype == _loc2_)
               {
                  return true;
               }
            }
         }
         for each(_loc2_ in CoC.instance.armors.Legendary())
         {
            for each(_loc1_ in this.itemSlots)
            {
               if(_loc1_.itype == _loc2_)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function allLegendaryItems() : Array
      {
         var _loc1_:Array = null;
         var _loc2_:ItemType = null;
         var _loc3_:ItemSlotClass = null;
         _loc1_ = [];
         for each(_loc2_ in CoC.instance.weapons.Legendary())
         {
            for each(_loc3_ in this.itemSlots)
            {
               if(_loc3_.itype == _loc2_)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         for each(_loc2_ in CoC.instance.weaponsrange.Legendary())
         {
            for each(_loc3_ in this.itemSlots)
            {
               if(_loc3_.itype == _loc2_)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         for each(_loc2_ in CoC.instance.shields.Legendary())
         {
            for each(_loc3_ in this.itemSlots)
            {
               if(_loc3_.itype == _loc2_)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         for each(_loc2_ in CoC.instance.armors.Legendary())
         {
            for each(_loc3_ in this.itemSlots)
            {
               if(_loc3_.itype == _loc2_)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         return _loc1_;
      }
      
      public function hasPureLegendaryItem() : Boolean
      {
         var _loc1_:ItemType = null;
         var _loc2_:ItemSlotClass = null;
         for each(_loc1_ in CoC.instance.weapons.legendaryPure())
         {
            for each(_loc2_ in this.itemSlots)
            {
               if(_loc2_.itype == _loc1_)
               {
                  return true;
               }
            }
         }
         for each(_loc1_ in CoC.instance.weaponsrange.legendaryPure())
         {
            for each(_loc2_ in this.itemSlots)
            {
               if(_loc2_.itype == _loc1_)
               {
                  return true;
               }
            }
         }
         for each(_loc1_ in CoC.instance.shields.legendaryPure())
         {
            for each(_loc2_ in this.itemSlots)
            {
               if(_loc2_.itype == _loc1_)
               {
                  return true;
               }
            }
         }
         for each(_loc1_ in CoC.instance.armors.legendaryPure())
         {
            for each(_loc2_ in this.itemSlots)
            {
               if(_loc2_.itype == _loc1_)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function allPureLegendaryItems() : Array
      {
         var _loc1_:Array = null;
         var _loc2_:ItemType = null;
         var _loc3_:ItemSlotClass = null;
         _loc1_ = [];
         for each(_loc2_ in CoC.instance.weapons.legendaryPure())
         {
            for each(_loc3_ in this.itemSlots)
            {
               if(_loc3_.itype == _loc2_)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         for each(_loc2_ in CoC.instance.weaponsrange.legendaryPure())
         {
            for each(_loc3_ in this.itemSlots)
            {
               if(_loc3_.itype == _loc2_)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         for each(_loc2_ in CoC.instance.shields.legendaryPure())
         {
            for each(_loc3_ in this.itemSlots)
            {
               if(_loc3_.itype == _loc2_)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         for each(_loc2_ in CoC.instance.armors.legendaryPure())
         {
            for each(_loc3_ in this.itemSlots)
            {
               if(_loc3_.itype == _loc2_)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         return _loc1_;
      }
      
      public function roomInExistingStack(param1:ItemType) : Number
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.itemSlots.length)
         {
            if(this.itemSlot(_loc2_).itype == param1 && this.itemSlot(_loc2_).quantity != 0 && this.itemSlot(_loc2_).quantity < param1.stackSize)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public function roomForItem(param1:ItemType) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:ItemSlotClass = null;
         _loc2_ = 0;
         _loc3_ = 0;
         while(_loc3_ < this.itemSlots.length)
         {
            _loc4_ = this.itemSlots[_loc3_];
            if(_loc4_.unlocked)
            {
               if(_loc4_.itype == param1)
               {
                  _loc2_ += _loc4_.roomLeft();
               }
               if(_loc4_.isEmpty())
               {
                  _loc2_ += param1.stackSize;
               }
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function itemSlot(param1:int) : ItemSlotClass
      {
         return this.itemSlots[param1];
      }
      
      public function emptySlot() : Number
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.itemSlots.length)
         {
            if(this.itemSlot(_loc1_).isEmpty() && this.itemSlot(_loc1_).unlocked)
            {
               return _loc1_;
            }
            _loc1_++;
         }
         return -1;
      }
      
      public function destroyItems(param1:ItemType, param2:Number, param3:Boolean = false) : Boolean
      {
         var _loc4_:ItemSlotClass = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         if(param2 <= 0)
         {
            return true;
         }
         if(param1.isNothing)
         {
            return false;
         }
         if(param3)
         {
            _loc6_ = AdventurerGuild.lootBag.itemCount(param1);
            if(_loc6_ > 0)
            {
               _loc6_ = Math.min(param2,_loc6_);
               AdventurerGuild.lootBag.removeItem(param1,_loc6_);
               param2 -= _loc6_;
            }
            if(param2 <= 0)
            {
               return true;
            }
            for each(_loc4_ in SceneLib.inventory.pearlStorageSlice())
            {
               if(_loc4_.itype == param1)
               {
                  param2 -= _loc4_.removeMany(param2);
                  if(param2 <= 0)
                  {
                     return true;
                  }
               }
            }
         }
         if(param2 <= 0)
         {
            return true;
         }
         _loc5_ = 0;
         while(_loc5_ < this.itemSlots.length)
         {
            _loc4_ = this.itemSlots[_loc5_];
            if(_loc4_.itype == param1)
            {
               param2 -= _loc4_.removeMany(param2);
            }
            if(param2 <= 0)
            {
               return true;
            }
            _loc5_ += 1;
         }
         return param2 <= 0;
      }
      
      public function lengthChange(param1:Number, param2:Number) : void
      {
         if(param1 < 0 && Boolean(flags[kFLAGS.HYPER_HAPPY]))
         {
            return;
         }
         if(param1 <= 1 && param1 > 0)
         {
            if(cocks.length == 1)
            {
               this.outputText("Your [cock] has grown slightly longer.");
            }
            if(cocks.length > 1)
            {
               if(param2 == 1)
               {
                  this.outputText("One of your [cocks] grows slightly longer.");
               }
               if(param2 > 1 && param2 < cocks.length)
               {
                  this.outputText("Some of your [cocks] grow slightly longer.");
               }
               if(param2 == cocks.length)
               {
                  this.outputText("Your [cocks] seem to fill up... growing a little bit larger.");
               }
            }
         }
         if(param1 > 1 && param1 < 3)
         {
            if(cocks.length == 1)
            {
               this.outputText("A very pleasurable feeling spreads from your groin as your [cock] grows permanently longer - at least an inch - and leaks pre-cum from the pleasure of the change.");
            }
            if(cocks.length > 1)
            {
               if(param2 == cocks.length)
               {
                  this.outputText("A very pleasurable feeling spreads from your groin as your [cocks] grow permanently longer - at least an inch - and leak plenty of pre-cum from the pleasure of the change.");
               }
               if(param2 == 1)
               {
                  this.outputText("A very pleasurable feeling spreads from your groin as one of your [cocks] grows permanently longer, by at least an inch, and leaks plenty of pre-cum from the pleasure of the change.");
               }
               if(param2 > 1 && param2 < cocks.length)
               {
                  this.outputText("A very pleasurable feeling spreads from your groin as " + num2Text(param2) + " of your [cocks] grow permanently longer, by at least an inch, and leak plenty of pre-cum from the pleasure of the change.");
               }
            }
         }
         if(param1 >= 3)
         {
            if(cocks.length == 1)
            {
               this.outputText("Your [cock] feels incredibly tight as a few more inches of length seem to pour out from your crotch.");
            }
            if(cocks.length > 1)
            {
               if(param2 == 1)
               {
                  this.outputText("Your [cocks] feel incredibly tight as one of their number begins to grow inch after inch of length.");
               }
               if(param2 > 1 && param2 < cocks.length)
               {
                  this.outputText("Your [cocks] feel incredibly number as " + num2Text(param2) + " of them begin to grow inch after inch of added length.");
               }
               if(param2 == cocks.length)
               {
                  this.outputText("Your [cocks] feel incredibly tight as inch after inch of length pour out from your groin.");
               }
            }
         }
         if(param1 > 0)
         {
            if(cocks[0].cockLength >= 8 && cocks[0].cockLength - param1 < 8)
            {
               if(cocks.length == 1)
               {
                  this.outputText("  <b>Most men would be overly proud to have a tool as long as yours.</b>");
               }
               if(cocks.length > 1)
               {
                  this.outputText("  <b>Most men would be overly proud to have one cock as long as yours, let alone " + multiCockDescript() + ".</b>");
               }
            }
            if(cocks[0].cockLength >= 12 && cocks[0].cockLength - param1 < 12)
            {
               if(cocks.length == 1)
               {
                  this.outputText("  <b>Your [cock] is so long it nearly swings to your knee at its full length.</b>");
               }
               if(cocks.length > 1)
               {
                  this.outputText("  <b>Your [cocks] are so long they nearly reach your knees when at full length.</b>");
               }
            }
            if(cocks[0].cockLength >= 16 && cocks[0].cockLength - param1 < 16)
            {
               if(cocks.length == 1)
               {
                  this.outputText("  <b>Your [cock] would look more at home on a large horse than you.</b>");
               }
               if(cocks.length > 1)
               {
                  this.outputText("  <b>Your [cocks] would look more at home on a large horse than on your body.</b>");
               }
               if(biggestTitSize() >= BreastCup.C)
               {
                  if(cocks.length == 1)
                  {
                     this.outputText("  You could easily stuff your [cock] between your breasts and give yourself the titty-fuck of a lifetime.");
                  }
                  if(cocks.length > 1)
                  {
                     this.outputText("  They reach so far up your chest it would be easy to stuff a few cocks between your breasts and give yourself the titty-fuck of a lifetime.");
                  }
               }
               else
               {
                  if(cocks.length == 1)
                  {
                     this.outputText("  Your [cock] is so long it easily reaches your chest.  The possibility of autofellatio is now a foregone conclusion.");
                  }
                  if(cocks.length > 1)
                  {
                     this.outputText("  Your [cocks] are so long they easily reach your chest.  Autofellatio would be about as hard as looking down.");
                  }
               }
            }
            if(cocks[0].cockLength >= 20 && cocks[0].cockLength - param1 < 20)
            {
               if(cocks.length == 1)
               {
                  this.outputText("  <b>As if the pulsing heat of your [cock] wasn\'t enough, the tip of your [cock] keeps poking its way into your view every time you get hard.</b>");
               }
               if(cocks.length > 1)
               {
                  this.outputText("  <b>As if the pulsing heat of your [cocks] wasn\'t bad enough, every time you get hard, the tips of your [cocks] wave before you, obscuring the lower portions of your vision.</b>");
               }
               if(cor > 40 && cor <= 60)
               {
                  if(cocks.length > 1)
                  {
                     this.outputText("  You wonder if there is a demon or beast out there that could take the full length of one of your [cocks]?");
                  }
                  if(cocks.length == 1)
                  {
                     this.outputText("  You wonder if there is a demon or beast out there that could handle your full length.");
                  }
               }
               if(cor > 60 && cor <= 80)
               {
                  if(cocks.length > 1)
                  {
                     this.outputText("  You daydream about being attacked by a massive tentacle beast, its tentacles engulfing your [cocks] to their hilts, milking you dry.\n\nYou smile at the pleasant thought.");
                  }
                  if(cocks.length == 1)
                  {
                     this.outputText("  You daydream about being attacked by a massive tentacle beast, its tentacles engulfing your [cock] to the hilt, milking it of all your cum.\n\nYou smile at the pleasant thought.");
                  }
               }
               if(cor > 80)
               {
                  if(cocks.length > 1)
                  {
                     this.outputText("  You find yourself fantasizing about impaling nubile young champions on your [cocks] in a year\'s time.");
                  }
               }
            }
         }
         if(param1 < 0 && param1 >= -1)
         {
            if(cocks.length == 1)
            {
               this.outputText("Your [cocks] has shrunk to a slightly shorter length.");
            }
            if(cocks.length > 1)
            {
               if(param2 == cocks.length)
               {
                  this.outputText("Your [cocks] have shrunk to a slightly shorter length.");
               }
               if(param2 > 1 && param2 < cocks.length)
               {
                  this.outputText("You feel " + num2Text(param2) + " of your [cocks] have shrunk to a slightly shorter length.");
               }
               if(param2 == 1)
               {
                  this.outputText("You feel " + num2Text(param2) + " of your [cocks] has shrunk to a slightly shorter length.");
               }
            }
         }
         if(param1 < -1 && param1 > -3)
         {
            if(cocks.length == 1)
            {
               this.outputText("Your [cocks] shrinks smaller, flesh vanishing into your groin.");
            }
            if(cocks.length > 1)
            {
               if(param2 == cocks.length)
               {
                  this.outputText("Your [cocks] shrink smaller, the flesh vanishing into your groin.");
               }
               if(param2 == 1)
               {
                  this.outputText("You feel " + num2Text(param2) + " of your [cocks] shrink smaller, the flesh vanishing into your groin.");
               }
               if(param2 > 1 && param2 < cocks.length)
               {
                  this.outputText("You feel " + num2Text(param2) + " of your [cocks] shrink smaller, the flesh vanishing into your groin.");
               }
            }
         }
         if(param1 <= -3)
         {
            if(cocks.length == 1)
            {
               this.outputText("A large portion of your [cocks]\'s length shrinks and vanishes.");
            }
            if(cocks.length > 1)
            {
               if(param2 == cocks.length)
               {
                  this.outputText("A large portion of your [cocks] recedes towards your groin, receding rapidly in length.");
               }
               if(param2 == 1)
               {
                  this.outputText("A single member of your [cocks] vanishes into your groin, receding rapidly in length.");
               }
               if(param2 > 1 && cocks.length > param2)
               {
                  this.outputText("Your [cocks] tingles as " + num2Text(param2) + " of your members vanish into your groin, receding rapidly in length.");
               }
            }
         }
      }
      
      public function killCocks(param1:Number, param2:Boolean = true) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         _loc3_ = 0;
         _loc5_ = 0;
         if(param1 < 0)
         {
            param1 = cocks.length;
         }
         while(param1 > 0)
         {
            _loc4_ = cocks.length;
            while(_loc4_ > 0)
            {
               _loc4_--;
               if(_loc5_ > cocks.length - 1)
               {
                  _loc5_ = 0;
               }
               if(cocks[_loc4_].cockLength <= cocks[_loc5_].cockLength)
               {
                  _loc5_ = _loc4_;
               }
            }
            removeCock(_loc5_,1);
            _loc3_++;
            param1--;
            if(cocks.length == 0)
            {
               param1 = 0;
            }
         }
         if(_loc3_ == 1)
         {
            if(cocks.length == 0 && param2)
            {
               this.outputText("<b>Your manhood shrinks into your body, disappearing completely.</b>");
               if(hasStatusEffect(StatusEffects.Infested))
               {
                  this.outputText("  Like rats fleeing a sinking ship, a stream of worms squirts free from your withering member, slithering away.");
               }
            }
            if(cocks.length == 1 && param2)
            {
               this.outputText("<b>Your smallest penis disappears, shrinking into your body and leaving you with just one [cock].</b>");
            }
            if(cocks.length > 1 && param2)
            {
               this.outputText("<b>Your smallest penis disappears forever, leaving you with just your [cocks].</b>");
            }
         }
         if(_loc3_ > 1)
         {
            if(cocks.length == 0 && param2)
            {
               this.outputText("<b>All your male endowments shrink smaller and smaller, disappearing one at a time.</b>");
               if(hasStatusEffect(StatusEffects.Infested))
               {
                  this.outputText("  Like rats fleeing a sinking ship, a stream of worms squirts free from your withering member, slithering away.");
               }
            }
            if(cocks.length == 1 && param2)
            {
               this.outputText("<b>You feel " + num2Text(_loc3_) + " cocks disappear into your groin, leaving you with just your [cock].</b>");
            }
            if(cocks.length > 1 && param2)
            {
               this.outputText("<b>You feel " + num2Text(_loc3_) + " cocks disappear into your groin, leaving you with [cocks].</b>");
            }
         }
         if(cocks.length == 0)
         {
            removeStatusEffect(StatusEffects.Infested);
            buff("Infested").remove();
         }
         if(cocks.length == 0 && balls > 0)
         {
            if(param2)
            {
               this.outputText(" <b>Your " + sackDescript() + " and [balls] shrink and disappear, vanishing into your groin.</b>");
            }
            balls = 0;
            ballSize = 1;
         }
      }
      
      public function modCumMultiplier(param1:Number) : Number
      {
         if(param1 == 0)
         {
            return param1;
         }
         if(param1 > 0)
         {
            if(hasPerk(PerkLib.MessyOrgasms))
            {
               param1 *= 2;
            }
         }
         else if(param1 < 0)
         {
            if(hasPerk(PerkLib.MessyOrgasms))
            {
               param1 *= 1;
            }
         }
         cumMultiplier += param1;
         return param1;
      }
      
      public function growCock(param1:Number, param2:Number) : Number
      {
         return (cocks[param1] as Cock).growCock(param2,hasPerk(PerkLib.BigCock));
      }
      
      public function thickenCock(param1:Number, param2:Number) : Number
      {
         return (cocks[param1] as Cock).thickenCock(param2,hasPerk(PerkLib.BigCock));
      }
      
      public function increaseEachCock(param1:Number) : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc2_ = 0;
         _loc3_ = 0;
         while(_loc3_ < cocks.length)
         {
            _loc2_ += this.growCock(_loc3_ as Number,param1);
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function differentTypesOfCocks() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         if(anemoneCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(foamingCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(catCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(demonCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(displacerCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(eldritchCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(dogCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(dragonCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(foxCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(wolfCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(horseCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(kirinCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(kangaCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(lizardCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(cavewyrmCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(raijuCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(pigCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(normalCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(tentacleCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(tentacleCocks() - stamenCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(avianCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(gryphonCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(beeCocks() > 0)
         {
            _loc1_ += 1;
         }
         if(insectCocks() > 0)
         {
            _loc1_ += 1;
         }
         return _loc1_;
      }
      
      public function goIntoHeat(param1:Boolean, param2:int = 1) : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc4_:HeatEffect = null;
         if(!hasVagina() || pregnancyIncubation != 0)
         {
            return false;
         }
         _loc3_ = 1;
         if(perkv1(IMutationsLib.HellcatParathyroidGlandsIM) >= 2)
         {
            _loc3_ += 0.5 * (perkv1(IMutationsLib.HellcatParathyroidGlandsIM) - 1);
         }
         if(inHeat)
         {
            if(param1)
            {
               this.outputText("\n\nYour mind clouds as your " + vaginaDescript(0) + " moistens.  Despite already being in heat, the desire to copulate constantly grows even larger.");
            }
            _loc4_ = statusEffectByType(StatusEffects.Heat) as HeatEffect;
            _loc4_.value1 += 5 * param2;
            _loc4_.value2 += 0.25 * param2 * _loc3_;
            _loc4_.value3 += 48 * param2;
            _loc4_.ApplyEffect();
         }
         else
         {
            if(param1)
            {
               this.outputText("\n\nYour mind clouds as your " + vaginaDescript(0) + " moistens.  Your hands begin stroking your body from top to bottom, your sensitive skin burning with desire.  Fantasies about bending over and presenting your needy pussy to a male overwhelm you as <b>you realize you have gone into heat!</b>");
            }
            createStatusEffect(StatusEffects.Heat,10 * param2,50 * param2 * _loc3_ / 100,48 * param2,0);
         }
         return true;
      }
      
      public function goIntoRut(param1:Boolean, param2:int = 1) : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc4_:RutEffect = null;
         if(!hasCock())
         {
            return false;
         }
         _loc3_ = 1;
         if(perkv1(IMutationsLib.HellcatParathyroidGlandsIM) >= 2)
         {
            _loc3_ += 0.5 * (perkv1(IMutationsLib.HellcatParathyroidGlandsIM) - 1);
         }
         if(inRut)
         {
            if(param1)
            {
               this.outputText("\n\nYour [cock] throbs and dribbles as your desire to mate intensifies.  You know that <b>you\'ve sunken deeper into rut</b>, but all that really matters is unloading into a cum-hungry cunt.");
            }
            _loc4_ = statusEffectByType(StatusEffects.Rut) as RutEffect;
            _loc4_.value1 += 100 * param2;
            _loc4_.value2 += 0.25 * param2 * _loc3_;
            _loc4_.value3 += 48 * param2;
            _loc4_.ApplyEffect();
         }
         else
         {
            if(param1)
            {
               this.outputText("\n\nYou stand up a bit straighter and look around, sniffing the air and searching for a mate.  Wait, what!?  It\'s hard to shake the thought from your head - you really could use a nice fertile hole to impregnate.  You slap your forehead and realize <b>you\'ve gone into rut</b>!");
            }
            createStatusEffect(StatusEffects.Rut,150 * param2,50 * param2 * _loc3_ / 100,100 * param2,0);
         }
         return true;
      }
      
      public function maxCombatLevel(param1:Number) : Number
      {
         var _loc2_:Number = NaN;
         _loc2_ = 10;
         if(level < 90)
         {
            _loc2_ += level;
         }
         else
         {
            _loc2_ += 90;
         }
         if(param1 == 1 && hasPerk(PerkLib.MeleeWeaponsMasterySu))
         {
            _loc2_ += 50;
         }
         if(param1 == 2 && hasPerk(PerkLib.RangeWeaponsMasterySu))
         {
            _loc2_ += 50;
         }
         if(param1 == 3 && hasPerk(PerkLib.SpellcastingMasterySu))
         {
            _loc2_ += 50;
         }
         return _loc2_;
      }
      
      public function CombatExpToLevelUp(param1:Number, param2:Number) : Number
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         _loc3_ = 10;
         _loc4_ = 5;
         if(hasPerk(PerkLib.SpellcastingMastery) && param2 == 3 || hasPerk(PerkLib.RangeWeaponsMastery) && param2 == 2 || hasPerk(PerkLib.MeleeWeaponsMastery) && param2 == 1)
         {
            _loc4_--;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) >= 2 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc4_--;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc4_ -= 2;
         }
         _loc5_ = param1 + 1;
         if(hasPerk(PerkLib.SpellcastingMasteryEx) && param2 == 3 || hasPerk(PerkLib.RangeWeaponsMasteryEx) && param2 == 2 || hasPerk(PerkLib.MeleeWeaponsMasteryEx) && param2 == 1)
         {
            _loc5_ = Math.round(1 + param1 * 0.5);
         }
         _loc6_ = param1 + 1;
         if(hasPerk(PerkLib.SpellcastingMasterySu) && param2 == 3 || hasPerk(PerkLib.RangeWeaponsMasterySu) && param2 == 2 || hasPerk(PerkLib.MeleeWeaponsMasterySu) && param2 == 1)
         {
            _loc6_ = Math.round(1 + param1 * 0.5);
         }
         return _loc3_ + _loc4_ * _loc5_ * _loc6_;
      }
      
      public function gainCombatXP(param1:int, param2:Number, param3:Boolean = false) : void
      {
         var _loc4_:Object = null;
         var _loc5_:Number = NaN;
         var _loc6_:Boolean = false;
         var _loc7_:Number = NaN;
         var _loc8_:Boolean = false;
         var _loc9_:Number = NaN;
         var _loc10_:String = null;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Boolean = false;
         var _loc15_:int = 0;
         var _loc16_:Number = NaN;
         var _loc17_:int = 0;
         var _loc18_:Array = null;
         var _loc19_:Array = null;
         var _loc20_:int = 0;
         _loc4_ = this.combatMastery[param1];
         _loc5_ = Number(_loc4_.level);
         _loc6_ = false;
         _loc7_ = Number(_loc4_.experience);
         _loc8_ = Boolean(_loc4_.melee);
         _loc9_ = Number(_loc4_.subtype);
         _loc10_ = _loc4_.desc;
         _loc11_ = this.CombatExpToLevelUp(_loc5_,_loc9_);
         _loc12_ = param2;
         _loc13_ = _loc7_ / _loc11_;
         _loc14_ = Combat.bonusAttackMasteries.indexOf(param1) != -1;
         _loc15_ = _loc8_ ? (param3 ? SceneLib.combat.maxCurrentAttacksOff() : SceneLib.combat.maxCurrentAttacksMain()) : SceneLib.combat.maxCurrentRangeAttacks();
         while(_loc12_ > 0)
         {
            _loc7_ += _loc12_;
            _loc12_ = 0;
            if(_loc5_ < this.maxCombatLevel(_loc9_) && _loc7_ >= _loc11_)
            {
               _loc6_ = true;
               if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) == 4 && rand(2) == 0)
               {
                  _loc5_ += 2;
               }
               else
               {
                  _loc5_ += 1;
               }
               this.outputText("\n<b>" + _loc10_ + " leveled up to " + _loc5_ + "!</b>\n");
               game.mainView.notificationView.popupIconText("CombatMastery" + _loc4_.combat,"CombatMastery" + _loc4_.combat,_loc10_ + " leveled up to " + _loc5_ + "!");
               _loc12_ = _loc7_ - _loc11_;
               _loc7_ = 0;
               _loc11_ = this.CombatExpToLevelUp(_loc5_,_loc9_);
            }
         }
         _loc4_.level = _loc5_;
         _loc4_.experience = _loc7_;
         _loc16_ = _loc7_ / _loc11_;
         if(!_loc6_ && _loc5_ < this.maxCombatLevel(_loc9_))
         {
            game.mainView.notificationView.popupProgressBar2("CombatMastery" + _loc4_.combat,"CombatMastery" + _loc4_.combat,trimSides(_loc10_).replace(/<\/b>/g,""),_loc13_,_loc16_);
         }
         if(_loc14_ && _loc6_)
         {
            _loc17_ = _loc8_ ? (param3 ? SceneLib.combat.maxCurrentAttacksOff() : SceneLib.combat.maxCurrentAttacksMain()) : SceneLib.combat.maxCurrentRangeAttacks();
            _loc18_ = _loc8_ ? (param3 ? this.masteryBonusAttacksMeleeOff : this.masteryBonusAttacksMeleeMain) : this.masteryBonusAttacksRanged;
            for each(_loc19_ in _loc18_)
            {
               if(_loc19_[0] == param1 && Boolean(_loc19_[1]))
               {
                  _loc20_ = 0;
                  while(_loc20_ < _loc19_[2].length)
                  {
                     if(this.combatMastery[_loc19_[0]].level == _loc19_[2][_loc20_])
                     {
                        this.outputText("\n<b>Thanks to your training, your maximum bonus attack count has increased to " + _loc17_ + "!</b>\n");
                        if(flags[kFLAGS.MULTIATTACK_STYLE_MAIN] == _loc15_ - 1)
                        {
                           flags[kFLAGS.MULTIATTACK_STYLE_MAIN] = _loc17_ - 1;
                        }
                     }
                     _loc20_++;
                  }
               }
            }
         }
      }
      
      public function get masteryBonusAttacksMeleeMain() : Array
      {
         return [[Combat.MASTERY_FERAL,this.isFeralCombat(),[10,20,30,40]],[Combat.MASTERY_GAUNTLET,this.isGauntletWeapon(),[10,20,30,40]],[Combat.MASTERY_UNARMED,this.isUnarmedCombat(),[10,20,30,40]],[Combat.MASTERY_SMALL,this.weapon.isSmall(),[10,20,30,40]],[Combat.MASTERY_LARGE,this.weapon.isLarge(),[15,30]],[Combat.MASTERY_MASSIVE,this.weapon.isMassive(),[30]],[Combat.MASTERY_NORMAL,this.weapon.isMedium(),[10,25,40]]];
      }
      
      public function get masteryBonusAttacksMeleeOff() : Array
      {
         return [[Combat.MASTERY_SMALL,this.weaponOff.isSmall(),[10,20,30,40]],[Combat.MASTERY_LARGE,this.weaponOff.isLarge(),[15,30]],[Combat.MASTERY_MASSIVE,this.weaponOff.isMassive(),[30]],[Combat.MASTERY_NORMAL,this.weaponOff.isMedium(),[10,25,40]]];
      }
      
      public function get masteryBonusAttacksRanged() : Array
      {
         return [[Combat.MASTERY_ARCHERY,this.isBowTypeWeapon(),[10,20,30,40,50]],[Combat.MASTERY_ARCHERY,this.isCrossbowTypeWeapon(),[15,30]],[Combat.MASTERY_THROWING,this.isThrownTypeWeapon(),[15,30]],[Combat.MASTERY_FIREARMS,this.isFirearmTypeWeapon(),[10,25,40]]];
      }
      
      public function nextBonusAttack(param1:Boolean = true, param2:Boolean = false) : int
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         _loc3_ = param1 ? (param2 ? this.masteryBonusAttacksMeleeOff : this.masteryBonusAttacksMeleeMain) : this.masteryBonusAttacksRanged;
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_[1])
            {
               _loc5_ = 0;
               while(_loc5_ < _loc4_[2].length)
               {
                  if(this.combatMastery[_loc4_[0]].level < _loc4_[2][_loc5_])
                  {
                     return _loc4_[2][_loc5_];
                  }
                  _loc5_++;
               }
               return -1;
            }
         }
         return -1;
      }
      
      public function calculateMaxAttacksForClass(param1:Boolean, param2:int) : int
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc3_ = param1 ? this.masteryBonusAttacksMeleeMain : this.masteryBonusAttacksRanged;
         _loc4_ = _loc3_[param2];
         _loc5_ = 1;
         if(_loc4_)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_[2].length)
            {
               if(this.combatMastery[_loc4_[0]].level < _loc4_[2][_loc6_])
               {
                  break;
               }
               _loc5_++;
               _loc6_++;
            }
         }
         return _loc5_;
      }
      
      public function calculateMultiAttacks(param1:Boolean = true, param2:Boolean = false) : int
      {
         var _loc3_:Number = NaN;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         _loc3_ = 1;
         _loc4_ = param1 ? (param2 ? this.masteryBonusAttacksMeleeOff : this.masteryBonusAttacksMeleeMain) : this.masteryBonusAttacksRanged;
         for each(_loc5_ in _loc4_)
         {
            if(_loc5_[1])
            {
               _loc6_ = 0;
               while(_loc6_ < _loc5_[2].length)
               {
                  if(this.combatMastery[_loc5_[0]].level < _loc5_[2][_loc6_])
                  {
                     break;
                  }
                  _loc3_++;
                  _loc6_++;
               }
               break;
            }
         }
         if(param1)
         {
            if((this.isSpearTypeWeapon() || this.weapon.isStaffType() && hasPerk(PerkLib.Shillelagh)) && this.isNotHavingShieldCuzPerksNotWorkingOtherwise() && hasPerk(PerkLib.ELFElvenSpearDancingFlurry1to4) && isElf())
            {
               _loc3_ += perkv1(PerkLib.ELFElvenSpearDancingFlurry1to4);
            }
            if(this.isFeralCombat() && (hasPerk(PerkLib.HistoryFeral) || hasPerk(PerkLib.PastLifeFeral)))
            {
               _loc3_ += 1;
            }
            if(this.isUnarmedCombat() && hasPerk(PerkLib.FlurryOfBlows))
            {
               _loc3_ += 2;
            }
         }
         else if(param2)
         {
            if((this.weaponOff.isSpearType() || this.weaponOff.isStaffType() && hasPerk(PerkLib.Shillelagh)) && hasPerk(PerkLib.ELFElvenSpearDancingFlurry1to4) && isElf())
            {
               _loc3_ += perkv1(PerkLib.ELFElvenSpearDancingFlurry1to4);
            }
         }
         else if(this.isBowTypeWeapon() && hasPerk(PerkLib.ELFMasterShot))
         {
            _loc3_ += 1;
         }
         return _loc3_;
      }
      
      public function getHighestMastery() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:int = 0;
         _loc1_ = 0;
         _loc2_ = 0;
         while(_loc2_ < this.combatMastery.length)
         {
            if(_loc1_ < this.combatMastery[_loc2_].level)
            {
               _loc1_ = Number(this.combatMastery[_loc2_].level);
            }
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getRapierTrainingLevel() : int
      {
         return flags[kFLAGS.RAPHAEL_RAPIER_TRANING];
      }
      
      public function MiningMulti() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 1;
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += perkv1(IMutationsLib.HumanVersatilityIM);
         }
         if(hasPerk(PerkLib.UtilitySkillsBeginner))
         {
            _loc1_ += 1;
         }
         if(hasPerk(PerkLib.UtilitySkillsApprentice))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.UtilitySkillsSkilled))
         {
            _loc1_ += 3;
         }
         if(hasPerk(PerkLib.UtilitySkillsProfessional))
         {
            _loc1_ += 4;
         }
         if(hasPerk(PerkLib.UtilitySkillsArtisan))
         {
            _loc1_ += 5;
         }
         if(this.miscjewelryName == "Mining Prodigy Bag")
         {
            _loc1_ += 3;
         }
         if(this.miscjewelryName2 == "Mining Prodigy Bag")
         {
            _loc1_ += 3;
         }
         if(hasKeyItem("Tel\'Adre Magazine Issue 10") >= 0)
         {
            _loc1_ *= 2;
         }
         return _loc1_;
      }
      
      public function maxMiningLevel() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 2;
         if(level < 18)
         {
            _loc1_ += level;
         }
         else
         {
            _loc1_ += 18;
         }
         return _loc1_;
      }
      
      public function MiningExpToLevelUp() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc1_ = 10;
         _loc2_ = this.miningLevel + 1;
         _loc3_ = 5;
         _loc4_ = this.miningLevel + 1;
         if(hasPerk(PerkLib.UtilitySkillsApprentice))
         {
            _loc2_--;
         }
         if(hasPerk(PerkLib.UtilitySkillsProfessional))
         {
            _loc2_ -= 2;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) >= 2 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc3_--;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc3_ -= 2;
         }
         if(hasPerk(PerkLib.UtilitySkillsBeginner))
         {
            _loc4_--;
         }
         if(hasPerk(PerkLib.UtilitySkillsSkilled))
         {
            _loc4_ -= 2;
         }
         if(hasPerk(PerkLib.UtilitySkillsArtisan))
         {
            _loc4_ -= 3;
         }
         return _loc1_ + _loc2_ * _loc3_ * _loc4_;
      }
      
      public function mineXP(param1:Number = 0) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1 == 0)
         {
            return;
         }
         _loc2_ = this.miningXP / this.MiningExpToLevelUp();
         this.miningXP += param1;
         game.mainView.notificationView.popupProgressBar2("mineXP","mineXP","Mining XP +" + param1,_loc2_,this.miningXP / this.MiningExpToLevelUp());
         while(this.miningLevel < this.maxMiningLevel())
         {
            _loc3_ = this.MiningExpToLevelUp();
            if(this.miningXP <= _loc3_)
            {
               break;
            }
            if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) == 4 && rand(2) == 0)
            {
               this.miningLevel += 2;
            }
            else
            {
               ++this.miningLevel;
            }
            this.outputText("\n\n<b>Mining skill leveled up to " + this.miningLevel + "!</b>");
            game.mainView.notificationView.popupIconText("mineXP","mineXP","Mining skill leveled up to " + this.miningLevel + "!");
            this.miningXP -= _loc3_;
         }
      }
      
      public function maxFarmingLevel() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 2;
         if(level < 48)
         {
            _loc1_ += level;
         }
         else
         {
            _loc1_ += 48;
         }
         return _loc1_;
      }
      
      public function FarmExpToLevelUp() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc1_ = 10;
         _loc2_ = this.farmingLevel + 1;
         _loc3_ = 5;
         _loc4_ = this.farmingLevel + 1;
         if(hasPerk(PerkLib.UtilitySkillsApprentice))
         {
            _loc2_--;
         }
         if(hasPerk(PerkLib.UtilitySkillsProfessional))
         {
            _loc2_ -= 2;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) >= 2 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc3_--;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc3_ -= 2;
         }
         if(hasPerk(PerkLib.UtilitySkillsBeginner))
         {
            _loc4_--;
         }
         if(hasPerk(PerkLib.UtilitySkillsSkilled))
         {
            _loc4_ -= 2;
         }
         if(hasPerk(PerkLib.UtilitySkillsArtisan))
         {
            _loc4_ -= 3;
         }
         return _loc1_ + _loc2_ * _loc3_ * _loc4_;
      }
      
      public function farmXP(param1:Number = 0) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1 == 0)
         {
            return;
         }
         _loc2_ = this.farmingXP / this.FarmExpToLevelUp();
         this.farmingXP += param1;
         game.mainView.notificationView.popupProgressBar2("farmXP","farmXP","Farming XP +" + param1,_loc2_,this.farmingXP / this.FarmExpToLevelUp());
         while(this.farmingLevel < this.maxFarmingLevel())
         {
            _loc3_ = this.FarmExpToLevelUp();
            if(this.farmingXP <= _loc3_)
            {
               break;
            }
            if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) == 4 && rand(2) == 0)
            {
               this.farmingLevel += 2;
            }
            else
            {
               ++this.farmingLevel;
            }
            this.outputText("\n\n<b>Farming skill leveled up to " + this.farmingLevel + "!</b>");
            game.mainView.notificationView.popupIconText("farmXP","farmXP","Farming skill leveled up to " + this.farmingLevel + "!");
            this.farmingXP -= _loc3_;
         }
      }
      
      public function FarmingMulti() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 1;
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += perkv1(IMutationsLib.HumanVersatilityIM);
         }
         if(hasPerk(PerkLib.UtilitySkillsBeginner))
         {
            _loc1_ += 1;
         }
         if(hasPerk(PerkLib.UtilitySkillsApprentice))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.UtilitySkillsSkilled))
         {
            _loc1_ += 3;
         }
         if(hasPerk(PerkLib.UtilitySkillsProfessional))
         {
            _loc1_ += 4;
         }
         if(hasPerk(PerkLib.UtilitySkillsArtisan))
         {
            _loc1_ += 5;
         }
         if(hasKeyItem("Tel\'Adre Magazine Issue 8") >= 0)
         {
            _loc1_ *= 2;
         }
         return _loc1_;
      }
      
      public function maxHerbalismLevel() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 2;
         if(hasPerk(PerkLib.MasterHerbalist))
         {
            if(level < 78)
            {
               _loc1_ += level;
            }
            else
            {
               _loc1_ += 78;
            }
         }
         else if(hasPerk(PerkLib.ExpertHerbalist))
         {
            if(level < 58)
            {
               _loc1_ += level;
            }
            else
            {
               _loc1_ += 58;
            }
         }
         else if(hasPerk(PerkLib.SkilledHerbalist))
         {
            if(level < 38)
            {
               _loc1_ += level;
            }
            else
            {
               _loc1_ += 38;
            }
         }
         else if(level < 18)
         {
            _loc1_ += level;
         }
         else
         {
            _loc1_ += 18;
         }
         return _loc1_;
      }
      
      public function HerbExpToLevelUp() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc1_ = 10;
         _loc2_ = this.herbalismLevel + 1;
         _loc3_ = 5;
         _loc4_ = this.herbalismLevel + 1;
         if(hasPerk(PerkLib.UtilitySkillsApprentice))
         {
            _loc2_--;
         }
         if(hasPerk(PerkLib.UtilitySkillsProfessional))
         {
            _loc2_ -= 2;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) >= 2 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc3_--;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc3_ -= 2;
         }
         if(hasPerk(PerkLib.UtilitySkillsBeginner))
         {
            _loc4_--;
         }
         if(hasPerk(PerkLib.UtilitySkillsSkilled))
         {
            _loc4_ -= 2;
         }
         if(hasPerk(PerkLib.UtilitySkillsArtisan))
         {
            _loc4_ -= 3;
         }
         return _loc1_ + _loc2_ * _loc3_ * _loc4_;
      }
      
      public function herbXP(param1:Number = 0) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1 == 0)
         {
            return;
         }
         _loc2_ = this.herbalismXP / this.HerbExpToLevelUp();
         this.herbalismXP += param1;
         game.mainView.notificationView.popupProgressBar2("herbXP","herbXP","Herbalism XP +" + param1,_loc2_,this.herbalismXP / this.HerbExpToLevelUp());
         while(this.herbalismLevel < this.maxHerbalismLevel())
         {
            _loc3_ = this.HerbExpToLevelUp();
            if(this.herbalismXP <= _loc3_)
            {
               break;
            }
            if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) == 4 && rand(2) == 0)
            {
               this.herbalismLevel += 2;
            }
            else
            {
               ++this.herbalismLevel;
            }
            this.outputText("\n\n<b>Herbalism skill leveled up to " + this.herbalismLevel + "!</b>");
            game.mainView.notificationView.popupIconText("herbXP","herbXP","Herbalism skill leveled up to " + this.herbalismLevel + "!");
            this.herbalismXP -= _loc3_;
         }
      }
      
      public function HerbalismMulti() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 1;
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += perkv1(IMutationsLib.HumanVersatilityIM);
         }
         if(hasPerk(PerkLib.UtilitySkillsBeginner))
         {
            _loc1_ += 1;
         }
         if(hasPerk(PerkLib.UtilitySkillsApprentice))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.UtilitySkillsSkilled))
         {
            _loc1_ += 3;
         }
         if(hasPerk(PerkLib.UtilitySkillsProfessional))
         {
            _loc1_ += 4;
         }
         if(hasPerk(PerkLib.UtilitySkillsArtisan))
         {
            _loc1_ += 5;
         }
         if(hasPerk(PerkLib.PlantKnowledge))
         {
            _loc1_ *= 2;
         }
         if(hasPerk(PerkLib.NaturalHerbalism))
         {
            _loc1_ *= 2;
         }
         if(hasKeyItem("Tel\'Adre Magazine Issue 5") >= 0)
         {
            _loc1_ *= 2;
         }
         return _loc1_;
      }
      
      public function giveAlchemyXP(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         _loc2_ = 1;
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && this.racialScore(Races.HUMAN) > 17)
         {
            _loc2_ += perkv1(IMutationsLib.HumanVersatilityIM);
         }
         if(hasPerk(PerkLib.UtilitySkillsBeginner))
         {
            _loc2_ += 1;
         }
         if(hasPerk(PerkLib.UtilitySkillsApprentice))
         {
            _loc2_ += 2;
         }
         if(hasPerk(PerkLib.UtilitySkillsSkilled))
         {
            _loc2_ += 3;
         }
         if(hasPerk(PerkLib.UtilitySkillsProfessional))
         {
            _loc2_ += 4;
         }
         if(hasPerk(PerkLib.UtilitySkillsArtisan))
         {
            _loc2_ += 5;
         }
         if(hasKeyItem("Tel\'Adre Magazine Issue 2") >= 0)
         {
            _loc2_ *= 2;
         }
         if(_loc2_ > 1)
         {
            param1 *= _loc2_;
         }
         this.alchemySkillStat.giveXp(param1);
      }
      
      public function usePotion(param1:PotionType) : void
      {
         param1.effect();
         this.changeNumberOfPotions(param1,-1);
         EngineCore.doNext(EventParser.playerMenu);
      }
      
      public function plantChlorophyllBoost() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0.1 * perkv1(IMutationsLib.PlantChlorophyllIM);
         if(perkv1(IMutationsLib.PlantChlorophyllIM) >= 4)
         {
            _loc1_ += 0.1;
         }
         return _loc1_;
      }
      
      public function maxTeaseLevel() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 16;
         if(hasPerk(PerkLib.SuperSensual))
         {
            if(level < 54)
            {
               _loc1_ += level;
            }
            else
            {
               _loc1_ += 54;
            }
         }
         else if(level < 24)
         {
            _loc1_ += level;
         }
         else
         {
            _loc1_ += 24;
         }
         return _loc1_;
      }
      
      public function teaseExpToLevelUp() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc1_ = 10;
         _loc2_ = this.teaseLevel + 1;
         _loc3_ = 5;
         _loc4_ = this.teaseLevel + 1;
         if(hasPerk(PerkLib.ArouseTheAudience))
         {
            _loc2_--;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) >= 2 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc3_--;
         }
         if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) >= 3 && this.racialScore(Races.HUMAN) > 17)
         {
            _loc3_ -= 2;
         }
         if(hasPerk(PerkLib.Sensual))
         {
            _loc3_ -= 2;
         }
         if(hasPerk(PerkLib.SuperSensual))
         {
            _loc3_--;
         }
         if(hasPerk(PerkLib.DazzlingDisplay))
         {
            _loc4_--;
         }
         if(hasPerk(PerkLib.CriticalPerformance))
         {
            _loc4_ -= 2;
         }
         return _loc1_ + _loc2_ * _loc3_ * _loc4_;
      }
      
      public function SexXP(param1:Number = 0) : void
      {
         var _loc2_:Number = NaN;
         if(param1 <= 0)
         {
            return;
         }
         _loc2_ = this.teaseXP / this.teaseExpToLevelUp();
         this.teaseXP += param1;
         if(this.teaseLevel < this.maxTeaseLevel())
         {
            if(this.teaseXP >= this.teaseExpToLevelUp())
            {
               if(hasMutation(IMutationsLib.HumanVersatilityIM) && perkv1(IMutationsLib.HumanVersatilityIM) == 4 && rand(2) == 0)
               {
                  this.teaseLevel += 2;
               }
               else
               {
                  ++this.teaseLevel;
               }
               this.outputText("\n<b>Tease skill leveled up to " + this.teaseLevel + "!</b>");
               this.teaseXP = 0;
               game.mainView.notificationView.popupIconText("TeaseXP","TeaseXP","Tease skill level up!");
            }
            else
            {
               game.mainView.notificationView.popupProgressBar2("TeaseXP","TeaseXP","Tease XP",_loc2_,this.teaseXP / this.teaseExpToLevelUp(),"#ff00ff");
            }
         }
      }
      
      public function cumOmeter(param1:Number = 0) : Number
      {
         flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] += param1;
         if(flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] > 100)
         {
            flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] = 100;
         }
         return flags[kFLAGS.SEXUAL_FLUIDS_LEVEL];
      }
      
      public function blockingBodyTransformations() : Boolean
      {
         return hasPerk(PerkLib.WendigoCurse) || hasPerk(PerkLib.ExanimationI) || hasStatusEffect(StatusEffects.ArigeanInfected) || tailType == Tail.ARIGEAN_GREEN || tailType == Tail.ARIGEAN_RED || tailType == Tail.ARIGEAN_YELLOW || tailType == Tail.ARIGEAN_PRINCESS || this.hasItemEffect(IELib.TfImmunity) || this.blockingSoulCohesionLoss();
      }
      
      public function blockingSoulCohesionLoss() : Boolean
      {
         return hasPerk(PerkLib.TransformationImmunity) || hasPerk(PerkLib.TransformationImmunity2) || hasPerk(PerkLib.TransformationImmunityBeeHandmaiden) || hasPerk(PerkLib.Undeath) || hasPerk(PerkLib.BlessingOfTheAncestorTree) || flags[kFLAGS.CURSE_OF_THE_JIANGSHI] == 2 || flags[kFLAGS.CURSE_OF_THE_JIANGSHI] == 3 || hasPerk(PerkLib.AlphaProtocol);
      }
      
      public function manticoreFeed() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         if(perkv1(IMutationsLib.ManticoreMetabolismIM) >= 1)
         {
            _loc3_ = 10;
            _loc4_ = speStat.value;
            if(hasPerk(PerkLib.Metabolization))
            {
               _loc3_ += 10;
            }
            if(hasPerk(PerkLib.ImprovedMetabolization))
            {
               _loc3_ += 10;
            }
            if(hasPerk(PerkLib.GreaterMetabolization))
            {
               _loc3_ += 10;
            }
            if(statStore.hasBuff("Feeding Euphoria"))
            {
               _loc4_ -= buff("Feeding Euphoria").getValueOfStatBuff("spe");
            }
            if(statStore.hasBuff("Milking Euphoria"))
            {
               _loc4_ -= buff("Milking Euphoria").getValueOfStatBuff("spe");
            }
            if(perkv1(IMutationsLib.ManticoreMetabolismIM) >= 2)
            {
               _loc5_ = 1;
               if(perkv1(IMutationsLib.ManticoreMetabolismIM) >= 3)
               {
                  _loc5_ *= 2;
               }
               if(buff("Feeding Euphoria").getValueOfStatBuff("spe") < Math.round(_loc4_ * 0.5 * _loc5_ + 0.5 * (1 + this.newGamePlusMod())))
               {
                  buff("Feeding Euphoria").addStats({"spe":Math.round(_loc4_ * 0.5)}).withText("Feeding Euphoria!").forHours(_loc3_ * 1.5);
               }
               else if(buff("Feeding Euphoria").getValueOfStatBuff("spe") >= Math.round(_loc4_ * 1.5 * _loc5_ + 1.5 * (1 + this.newGamePlusMod())))
               {
                  buff("Feeding Euphoria").addDuration(3);
               }
            }
            else if(buff("Feeding Euphoria").getValueOfStatBuff("spe") < Math.round(_loc4_ * 0.5))
            {
               buff("Feeding Euphoria").addStats({"spe":Math.round(_loc4_ * 0.5)}).withText("Feeding Euphoria!").forHours(_loc3_);
            }
            else if(buff("Feeding Euphoria").getValueOfStatBuff("spe") >= 1.5)
            {
               buff("Feeding Euphoria").addDuration(2);
            }
         }
         this.pc.HPChange(Math.round(maxHP() * 0.2),true,false);
         this.cumOmeter(40);
         cor += 2;
         _loc1_ = 100;
         if(this.hunger + _loc1_ > maxHunger())
         {
            _loc1_ = maxHunger() - this.hunger - 1;
         }
         this.refillHunger(_loc1_);
         _loc2_ = 50;
         if(perkv1(IMutationsLib.ManticoreMetabolismIM) >= 2)
         {
            _loc2_ *= 2;
         }
         tailVenom += _loc2_;
         if(tailVenom > maxVenom())
         {
            tailVenom = maxVenom();
         }
      }
      
      public function displacerFeed() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(perkv1(IMutationsLib.DisplacerMetabolismIM) >= 1)
         {
            _loc2_ = 10;
            _loc3_ = speStat.value;
            if(hasPerk(PerkLib.Metabolization))
            {
               _loc2_ += 10;
            }
            if(hasPerk(PerkLib.ImprovedMetabolization))
            {
               _loc2_ += 10;
            }
            if(hasPerk(PerkLib.GreaterMetabolization))
            {
               _loc2_ += 10;
            }
            if(statStore.hasBuff("Feeding Euphoria"))
            {
               _loc3_ -= buff("Feeding Euphoria").getValueOfStatBuff("spe");
            }
            if(statStore.hasBuff("Milking Euphoria"))
            {
               _loc3_ -= buff("Milking Euphoria").getValueOfStatBuff("spe");
            }
            if(perkv1(IMutationsLib.DisplacerMetabolismIM) >= 2)
            {
               if(buff("Milking Euphoria").getValueOfStatBuff("spe") < Math.round(_loc3_ * (0.25 + 0.25 * (1 + this.newGamePlusMod()))))
               {
                  buff("Milking Euphoria").addStats({
                     "str.mult":0.5,
                     "spe":Math.round(_loc3_ * 0.25),
                     "int.mult":-0.25
                  }).withText("Milking Euphoria!").forHours(_loc2_ * 1.5);
               }
               else if(buff("Milking Euphoria").getValueOfStatBuff("spe") >= Math.round(_loc3_ * (0.75 + 0.75 * (1 + this.newGamePlusMod()))))
               {
                  buff("Milking Euphoria").addDuration(3);
               }
            }
            else if(buff("Milking Euphoria").getValueOfStatBuff("spe") < Math.round(_loc3_ * 0.25))
            {
               buff("Milking Euphoria").addStats({
                  "str.mult":0.5,
                  "spe":Math.round(_loc3_ * 0.25),
                  "int.mult":-0.25
               }).withText("Milking Euphoria!").forHours(_loc2_);
            }
            else if(buff("Milking Euphoria").getValueOfStatBuff("spe") >= Math.round(_loc3_ * 0.75))
            {
               buff("Milking Euphoria").addDuration(2);
            }
         }
         this.pc.HPChange(Math.round(maxHP() * 0.2),true,false);
         this.cumOmeter(40);
         cor += 2;
         _loc1_ = 100;
         if(this.hunger + _loc1_ > maxHunger())
         {
            _loc1_ = maxHunger() - this.hunger - 1;
         }
         this.refillHunger(_loc1_);
      }
      
      public function hollowFeedSoulPointsCap() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 60;
         if(perkv1(PerkLib.ExanimationIII) > 0)
         {
            _loc1_ += 152;
         }
         if(perkv1(PerkLib.ExanimationIII) > 1)
         {
            _loc1_ += 152;
         }
         if(perkv1(PerkLib.ExanimationIII) > 2)
         {
            _loc1_ += 52;
         }
         return _loc1_;
      }
      
      public function hollowFeed(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc2_ = 0;
         if(param1 == 0 || param1 == 1)
         {
            this.pc.SoulforceChange(Math.round(maxSoulforce() * 0.1));
            _loc2_ += Math.round(maxHunger() * 0.15);
            if(hasPerk(PerkLib.ExanimationII) && param1 == 1)
            {
               addPerkValue(PerkLib.ExanimationII,1,1);
               if(perkv1(PerkLib.ExanimationII) > this.hollowFeedSoulPointsCap())
               {
                  setPerkValue(PerkLib.ExanimationII,1,this.hollowFeedSoulPointsCap());
               }
            }
         }
         if(param1 == 2)
         {
            this.pc.SoulforceChange(Math.round(maxSoulforce() * 0.1));
            _loc2_ += Math.round(maxHunger() * 0.15);
            addPerkValue(PerkLib.ExanimationII,1,1);
            if(perkv1(PerkLib.ExanimationII) > this.hollowFeedSoulPointsCap())
            {
               setPerkValue(PerkLib.ExanimationII,1,this.hollowFeedSoulPointsCap());
            }
         }
         if(param1 == 3)
         {
            this.pc.SoulforceChange(Math.round(maxSoulforce() * 0.25));
            this.pc.HPChange(Math.round(maxHP() * 0.1),true,false);
            _loc2_ += Math.round(maxHunger() * 0.1);
            if(hasPerk(PerkLib.ExanimationII))
            {
               addPerkValue(PerkLib.ExanimationII,1,3);
               if(perkv1(PerkLib.ExanimationII) > this.hollowFeedSoulPointsCap())
               {
                  setPerkValue(PerkLib.ExanimationII,1,this.hollowFeedSoulPointsCap());
               }
            }
         }
         if(param1 == 4)
         {
            this.pc.SoulforceChange(Math.round(maxSoulforce() * 0.3));
            this.pc.HPChange(Math.round(maxHP() * 0.3),true,false);
            _loc2_ += Math.round(maxHunger() * 0.3);
            if(game.monster is Goblin || game.monster is GoblinAssassin || game.monster is GoblinShaman || game.monster is GoblinWarrior)
            {
               addStatusValue(StatusEffects.SoulEaterCounters1,3,1);
               ++flags[kFLAGS.GOBLINS_KILLED];
            }
            else if(game.monster is Hollow)
            {
               addStatusValue(StatusEffects.SoulEaterCounters1,2,1);
            }
            else
            {
               addStatusValue(StatusEffects.SoulEaterCounters1,1,1);
            }
            if(hasPerk(PerkLib.ExanimationII))
            {
               addPerkValue(PerkLib.ExanimationII,1,5);
               if(perkv1(PerkLib.ExanimationII) > this.hollowFeedSoulPointsCap())
               {
                  setPerkValue(PerkLib.ExanimationII,1,this.hollowFeedSoulPointsCap());
               }
               if(!hasPerk(PerkLib.ExanimationIII) && perkv2(PerkLib.ExanimationII) < 1)
               {
                  addPerkValue(PerkLib.ExanimationII,2,1);
               }
               if(perkv1(PerkLib.ExanimationIII) == 1 && perkv2(PerkLib.ExanimationII) < 2 && game.monster is Hollow)
               {
                  addPerkValue(PerkLib.ExanimationII,2,1);
               }
            }
         }
         _loc3_ = this.hunger;
         this.hunger += _loc2_;
         if(this.hunger > maxHunger())
         {
            this.hunger = maxHunger();
         }
         if(this.hunger > _loc3_)
         {
            CoC.instance.mainViewManager.showStatUp("hunger");
         }
         if(this.hunger > _loc3_)
         {
            CoC.instance.mainViewManager.showStatUp("hunger");
         }
         if(param1 == 4)
         {
            dynStats("cor",10);
         }
         else
         {
            dynStats("lus",0,"scale",false);
         }
         EngineCore.statScreenRefresh();
      }
      
      public function wendigoFeed() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc1_ = 10;
         _loc2_ = 1;
         _loc3_ = 100;
         if(hasPerk(PerkLib.Metabolization))
         {
            _loc1_ += 10;
         }
         if(hasPerk(PerkLib.ImprovedMetabolization))
         {
            _loc1_ += 10;
         }
         if(hasPerk(PerkLib.GreaterMetabolization))
         {
            _loc1_ += 10;
         }
         if(perkv1(IMutationsLib.WendigoMetabolismIM) >= 1)
         {
            _loc2_ += perkv1(IMutationsLib.WendigoMetabolismIM);
            _loc3_ += 50 * perkv1(IMutationsLib.WendigoMetabolismIM);
         }
         if(statStore.hasBuff("Wendigo Feeding"))
         {
            statStore.replaceBuffObject({
               "str.mult":0.01 * perkv2(PerkLib.EndlessHunger),
               "tou.mult":0.01 * perkv2(PerkLib.EndlessHunger)
            },"Wendigo Feeding",{"text":"Wendigo Feeding"});
            buff("Wendigo Feeding").addDuration(_loc2_);
            addPerkValue(PerkLib.EndlessHunger,2,_loc2_);
            if(perkv2(PerkLib.EndlessHunger) > _loc3_)
            {
               setPerkValue(PerkLib.EndlessHunger,2,_loc3_);
            }
         }
         else
         {
            buff("Wendigo Feeding").addStats({
               "str.mult":0.01,
               "tou.mult":0.01
            }).withText("Wendigo Feeding").forHours(_loc1_);
            setPerkValue(PerkLib.EndlessHunger,2,1);
         }
         if(hasPerk(PerkLib.EndlessHunger) && perkv1(PerkLib.EndlessHunger) > 0)
         {
            setPerkValue(PerkLib.EndlessHunger,1,0);
         }
         this.refillHunger(30,false);
      }
      
      public function myconidAbsorbNutrient() : void
      {
         addPerkValue(PerkLib.AbsorbNutrient,2,1);
         this.pc.HPChange((100 + tou * 2) * 1,true,false);
         this.pc.ManaChange((100 + inte * 2) * 1);
         this.pc.SoulforceChange((100 + wis * 2) * 1);
         EngineCore.changeFatigue(-((100 + spe * 2) * 1));
         if(perkv2(PerkLib.AbsorbNutrient) > 125)
         {
            this.outputText("You sigh in delight as you fully absorb the nutrient from your most recent meal into your cap yet unable to evolve further your cap instead release this in the form of a metabolic boost as you feel a surge in your esper ability.");
            setPerkValue(PerkLib.AbsorbNutrient,4,24);
         }
         else
         {
            this.outputText("You sigh in delight as you fully absorb the nutrient from your most recent meal into your cap.");
            if(perkv2(PerkLib.AbsorbNutrient) == 15 || perkv2(PerkLib.AbsorbNutrient) == 25)
            {
               horns.count += 2;
               this.outputText("Your mushroom cap seems to have increased in size and strangely your mind is starting to clear. Though you struggle to form coherent sentences you are no longer as mindlessly driven as before.\n\n");
               addPerkValue(PerkLib.AbsorbNutrient,1,1);
            }
            if(perkv2(PerkLib.AbsorbNutrient) == 35 || perkv2(PerkLib.AbsorbNutrient) == 50 || perkv2(PerkLib.AbsorbNutrient) == 75 || perkv2(PerkLib.AbsorbNutrient) == 100 || perkv2(PerkLib.AbsorbNutrient) == 125)
            {
               horns.count += 2;
               this.outputText("Your mushroom cap seems to have grown in size again and you finally are back to a normal level of thinking though occasional lusty thoughts still cloud your mind.\n\n");
               this.outputText("Your cap and frill begin to change color to ");
               if(perkv2(PerkLib.AbsorbNutrient) == 35)
               {
                  this.outputText("red");
               }
               if(perkv2(PerkLib.AbsorbNutrient) == 50)
               {
                  this.outputText("yellow");
               }
               if(perkv2(PerkLib.AbsorbNutrient) == 75)
               {
                  this.outputText("green");
               }
               if(perkv2(PerkLib.AbsorbNutrient) == 100)
               {
                  this.outputText("blue");
               }
               if(perkv2(PerkLib.AbsorbNutrient) == 125)
               {
                  this.outputText("royal purple");
               }
               this.outputText(" as some fluids pumps down from your cap directly into your brain. Your consciousness, albeit still horny feel clearer and far more smarter.\n\n");
               addPerkValue(PerkLib.AbsorbNutrient,1,1);
            }
         }
         this.outputText("\n\n");
      }
      
      public function slimeGrowth() : void
      {
         var _loc1_:Number = NaN;
         if(hasStatusEffect(StatusEffects.SlimeCraving))
         {
            if(perkv1(IMutationsLib.SlimeMetabolismIM) >= 3)
            {
               buff("Fluid Growth").addStats({"tou.mult":0.02}).withText("Fluid Growth!");
               if(hasPerk(PerkLib.DarkSlimeCore))
               {
                  buff("Fluid Growth").addStats({"int.mult":0.02}).withText("Fluid Growth!");
               }
            }
            else
            {
               buff("Fluid Growth").addStats({"tou.mult":0.01}).withText("Fluid Growth!");
               if(hasPerk(PerkLib.DarkSlimeCore))
               {
                  buff("Fluid Growth").addStats({"int.mult":0.01}).withText("Fluid Growth!");
               }
            }
         }
         this.pc.HPChange(Math.round(maxHP() * 0.2),true,false);
         this.cumOmeter(40);
         cor += 2;
         _loc1_ = 100;
         if(this.hunger + _loc1_ > maxHunger())
         {
            _loc1_ = maxHunger() - this.hunger - 1;
         }
         this.refillHunger(_loc1_);
      }
      
      public function sexReward(param1:String = "Default", param2:String = "Default", param3:Boolean = true, param4:Boolean = true) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         if(Boolean(param4) && Boolean(param1) && param1.toLowerCase() != "no")
         {
            this.slimeFeed();
            if(hasPerk(PerkLib.AbsorbNutrient))
            {
               this.myconidAbsorbNutrient();
            }
            if(isGargoyle() && hasPerk(PerkLib.GargoyleCorrupted))
            {
               this.refillGargoyleHunger(30);
            }
            if((this.isRace(Races.JIANGSHI) || this.isRace(Races.MUMMY)) && hasPerk(PerkLib.EnergyDependent))
            {
               this.EnergyDependentRestore();
            }
            if(hasPerk(PerkLib.DemonEnergyThirst))
            {
               _loc5_ = 1;
               if(perkv1(IMutationsLib.FiendishMetabolismIM) >= 4)
               {
                  _loc5_ *= 2;
               }
               if(this.hunger < maxHunger())
               {
                  this.refillHunger(10 * _loc5_,false,true);
               }
               this.pc.HPChange((100 + tou * 2) * _loc5_,true,false);
               this.pc.ManaChange((100 + inte * 2) * _loc5_);
               EngineCore.changeFatigue(-((100 + spe * 2) * _loc5_));
               this.outputText("You feel energised and empowered by the energy drained out of the fluid of your recent fuck. What a meal!\n\n");
               addPerkValue(PerkLib.DemonEnergyThirst,1,1);
            }
            if(perkv1(IMutationsLib.FiendishMetabolismIM) >= 1)
            {
               _loc6_ = statusEffectv1(StatusEffects.DemonEnergyThirstFeed);
               _loc7_ = 5 * perkv1(IMutationsLib.FiendishMetabolismIM);
               if(_loc6_ > _loc7_)
               {
                  _loc6_ = _loc7_;
               }
               if(hasStatusEffect(StatusEffects.DemonEnergyThirstFeed) && statusEffectv1(StatusEffects.DemonEnergyThirstFeed) < _loc6_)
               {
                  addStatusValue(StatusEffects.DemonEnergyThirstFeed,1,1);
               }
               else
               {
                  createStatusEffect(StatusEffects.DemonEnergyThirstFeed,1,0,0,0);
               }
            }
            if(hasPerk(PerkLib.KitsuneEnergyThirst))
            {
               createStatusEffect(StatusEffects.KitsuneEnergyThirstFeed,0,0,0,0);
            }
            switch(param1)
            {
               case "cum":
                  if(hasStatusEffect(StatusEffects.Overheat) && inHeat)
                  {
                     if(statusEffectv3(StatusEffects.Overheat) != 1)
                     {
                        addStatusValue(StatusEffects.Overheat,3,1);
                     }
                  }
                  if(hasPerk(PerkLib.ManticoreCumAddict))
                  {
                     this.manticoreFeed();
                  }
                  if(hasPerk(PerkLib.EndlessHunger))
                  {
                     this.wendigoFeed();
                  }
                  if(hasPerk(PerkLib.SpiritualHunger) && !CoC.instance.monster.hasPerk(PerkLib.EnemyTrueDemon))
                  {
                     this.hollowFeed(2);
                  }
                  if(this.fiendishMetabolismNFER() || this.undeadMetabolismNFER())
                  {
                     this.refillHunger(10,false,true);
                  }
                  break;
               case "vaginalFluids":
                  if(hasStatusEffect(StatusEffects.Overheat) && inRut)
                  {
                     if(statusEffectv3(StatusEffects.Overheat) != 1)
                     {
                        addStatusValue(StatusEffects.Overheat,3,1);
                     }
                  }
                  if(hasPerk(PerkLib.EndlessHunger))
                  {
                     this.wendigoFeed();
                  }
                  if(hasPerk(PerkLib.SpiritualHunger) && !CoC.instance.monster.hasPerk(PerkLib.EnemyTrueDemon))
                  {
                     this.hollowFeed(2);
                  }
                  if(this.fiendishMetabolismNFER() || this.undeadMetabolismNFER())
                  {
                     this.refillHunger(10,false,true);
                  }
                  break;
               case "saliva":
                  break;
               case "milk":
                  if(hasPerk(PerkLib.DisplacerMilkAddict))
                  {
                     this.displacerFeed();
                  }
                  if((hasPerk(PerkLib.EmptyVessel) || hasPerk(PerkLib.SpiritualHunger)) && !CoC.instance.monster.hasPerk(PerkLib.EnemyTrueDemon))
                  {
                     this.hollowFeed(2);
                  }
                  this.refillHunger(10,false,true);
            }
         }
         this.SexXP(5 + level);
         if(this.armor == game.armors.SCANSC)
         {
            this.SexXP(5 + level);
         }
         if(param3)
         {
            statStore.removeBuffs("Supercharged");
            this.orgasm(param2);
         }
      }
      
      public function orgasm(param1:String = "Default") : void
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc2_ = this.orgasmFinalType(param1);
         dynStats("lus=",0,"sca",false);
         hoursSinceCum = 0;
         ++flags[kFLAGS.TIMES_ORGASMED];
         if(_loc2_ == "Dick")
         {
            if(CoC.instance.inCombat)
            {
               if(hasPerk(PerkLib.DominantAlpha))
               {
                  createOrAddStatusEffect(StatusEffects.DominantAlpha,1,3);
               }
            }
            if(SceneLib.exgartuan.dickPresent())
            {
               SceneLib.exgartuan.dickSleep(4 + rand(4));
            }
            if(hasPerk(PerkLib.EasterBunnyBalls) && ballSize > 3)
            {
               createStatusEffect(StatusEffects.EasterBunnyCame,0,0,0,0);
            }
            if(perkv1(IMutationsLib.NukiNutsIM) >= 2)
            {
               _loc3_ = cumQ();
               _loc4_ = 0;
               _loc3_ = int(_loc3_);
               if(_loc3_ > 10)
               {
                  _loc4_ = 2 + int(_loc3_ / 100) * 2;
               }
               if(perkv1(IMutationsLib.NukiNutsIM) >= 3)
               {
                  _loc4_ *= 2;
               }
               if(_loc4_ > 0)
               {
                  gems += _loc4_;
                  EngineCore.outputText("\n\nBefore moving on you grab the " + _loc4_ + " gems you came from your " + cockDescript(0) + ".</b>\n\n");
               }
            }
            if(countCockSocks("gilded") > 0)
            {
               _loc5_ = rand(cocks.length);
               _loc6_ = rand(cocks[_loc5_].cockThickness) + countCockSocks("gilded");
               EngineCore.outputText("\n\nFeeling some minor discomfort in your " + cockDescript(_loc5_) + " you slip it out of your [armor] and examine it. <b>With a little exploratory rubbing and massaging, you manage to squeeze out " + _loc6_ + " gems from its cum slit.</b>\n\n");
               gems += _loc6_;
            }
            if(hasPerk(IMutationsLib.HellhoundFireBallsIM))
            {
               addPerkValue(IMutationsLib.HellhoundFireBallsIM,2,1);
            }
            if(this.weaponRange == game.weaponsrange.SAGITTB && !statStore.hasBuff("Sagittarius Focus"))
            {
               if(statStore.hasBuff("Sagittarius Curse"))
               {
                  buff("Sagittarius Curse").remove();
               }
               statStore.addBuffObject({
                  "wis.mult":0.01 * Math.round(lib / 2),
                  "int.mult":0.01 * Math.round(lib / 2)
               },"Sagittarius Focus",{"text":"The immense relief you felt after plunging your aching horse cock in a wet hole grants you improved focus!"});
            }
         }
         if(SceneLib.exgartuan.boobsPresent())
         {
            SceneLib.exgartuan.boobsSleep(4 + rand(4));
         }
      }
      
      public function orgasmFinalType(param1:String = "Default") : String
      {
         switch(param1)
         {
            case "VaginalAnal":
               return hasVagina() ? "Vaginal" : "Anal";
            case "DickAnal":
               return hasCock() ? "Dick" : "Anal";
            case "Default":
            case "Generic":
            case "DickVaginal":
               return hasCock() ? "Dick" : (hasVagina() ? "Vaginal" : "Anal");
            default:
               return param1;
         }
      }
      
      public function orgasmRaijuStyle(param1:String = "Default") : void
      {
         this.orgasm(param1);
         if(hasStatusEffect(StatusEffects.RaijuLightningStatus))
         {
            this.outputText("\n\nAs you finish masturbating you feel a jolt in your genitals, as if for a small moment the raiju discharge was brought back, increasing the intensity of the pleasure and your desire to touch yourself. Electricity starts coursing through your body again by intermittence as something in you begins to change.");
            addStatusValue(StatusEffects.RaijuLightningStatus,1,6);
            dynStats("lus",60 + rand(20),"sca",false);
            game.mutations.voltageTopaz(false,this);
         }
         else
         {
            this.outputText("\n\nAfter this electrifying orgasm your lust only raises higher than the sky above. You will need a partner to fuck with in order to discharge your ramping up desire and electricity.");
            dynStats("lus",maxLust() * 0.1,"sca",false);
         }
      }
      
      public function EnergyDependentRestore() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         _loc1_ = buff("Energy Vampire").getValueOfStatBuff("int.mult");
         _loc2_ = buff("Energy Vampire").getValueOfStatBuff("spe.mult");
         if(hasStatusEffect(StatusEffects.AlterBindScroll2))
         {
            if(_loc1_ < 1.8)
            {
               buff("Energy Vampire").addStats({"int.mult":0.2}).withText("Energy Vampire");
            }
            if(_loc2_ < 0.9)
            {
               buff("Energy Vampire").addStats({"spe.mult":0.1}).withText("Energy Vampire");
            }
         }
         else
         {
            if(_loc1_ < 0.9)
            {
               buff("Energy Vampire").addStats({"int.mult":0.1}).withText("Energy Vampire");
            }
            if(_loc2_ < 0.45)
            {
               buff("Energy Vampire").addStats({"spe.mult":0.05}).withText("Energy Vampire");
            }
         }
         if(!CoC.instance.monster.hasPerk(PerkLib.EnemyTrueDemon))
         {
            if(hasStatusEffect(StatusEffects.AlterBindScroll2))
            {
               soulforce += maxSoulforce() * 0.08;
            }
            else
            {
               soulforce += maxSoulforce() * 0.04;
            }
            if(soulforce > maxOverSoulforce())
            {
               soulforce = maxOverSoulforce();
            }
            this.outputText(" You feel slightly more alive from the soulforce you vampirised from your sexual partner orgasm.");
         }
         _loc3_ = 25 + lib / 2;
         if(perkv1(IMutationsLib.StillHeartIM) >= 1)
         {
            _loc3_ *= 1 + 0.01 * perkv1(IMutationsLib.StillHeartIM);
         }
         if(perkv1(IMutationsLib.StillHeartIM) >= 3)
         {
            _loc3_ += Math.round(maxHP() * 0.01 * (perkv1(IMutationsLib.StillHeartIM) - 2));
         }
         if(perkv1(IMutationsLib.StillHeartIM) >= 2)
         {
            this.pc.HPChange(_loc3_,true,true);
         }
         else
         {
            this.pc.HPChange(_loc3_,true,false);
         }
         this.pc.ManaChange(25 + inte / 2);
         EngineCore.changeFatigue(-(25 + spe / 2));
         if(perkv1(IMutationsLib.UndeadMetabolismIM) >= 4 && SceneLib.combat.inCombat)
         {
            _loc4_ = Math.round(level / 10) * 0.01;
            CoC.instance.monster.addCurse("tou.mult",_loc4_,2);
         }
         removeCurse("lib",5,1);
         removeCurse("lib",5,2);
         if(hasPerk(PerkLib.SoulDrain))
         {
            addPerkValue(PerkLib.SoulDrain,1,1);
         }
      }
      
      public function bansheeSoulDrainingScream() : void
      {
         var _loc1_:Number = NaN;
         _loc1_ = 1;
         if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH)
         {
            _loc1_ += 0.5;
         }
         this.pc.SoulforceChange(Math.round((25 + wis / 2) * _loc1_));
         this.refillHunger(10 * _loc1_,false,true);
      }
      
      public function displacerFeedFromBottle() : void
      {
         if(perkv1(IMutationsLib.DisplacerMetabolismIM) >= 1)
         {
            if(perkv1(IMutationsLib.DisplacerMetabolismIM) >= 2)
            {
               if(buff("Milking Euphoria").getValueOfStatBuff("spe.mult") < 0.25 + 0.25 * (1 + this.newGamePlusMod()))
               {
                  buff("Milking Euphoria").addStats({
                     "str.mult":0.05,
                     "spe.mult":0.05,
                     "int.mult":-0.05
                  }).withText("Milking Euphoria!").forHours(10);
               }
               else if(buff("Milking Euphoria").getValueOfStatBuff("spe.mult") >= 0.75 + 0.75 * (1 + this.newGamePlusMod()))
               {
                  buff("Milking Euphoria").addDuration(2);
               }
            }
            else if(buff("Milking Euphoria").getValueOfStatBuff("spe.mult") < 0.05)
            {
               buff("Milking Euphoria").addStats({
                  "str.mult":0.05,
                  "spe.mult":0.05,
                  "int.mult":-0.05
               }).withText("Milking Euphoria!").forHours(6);
            }
            else if(buff("Milking Euphoria").getValueOfStatBuff("spe.mult") >= 0.75)
            {
               buff("Milking Euphoria").addDuration(1);
            }
         }
         this.pc.HPChange(Math.round(maxHP() * 0.05),true,false);
      }
      
      public function hasUniquePregnancy() : Boolean
      {
         return this.isSlime() || this.isHarpy() || this.isGoblinoid() || isAlraune();
      }
      
      public function impregnationRacialCheck() : void
      {
         if(this.isGoblinoid())
         {
            knockUp(PregnancyStore.PREGNANCY_GOBLIN,PregnancyStore.INCUBATION_GOBLIN);
         }
         else if(this.isSlime())
         {
            knockUp(PregnancyStore.PREGNANCY_GOO_GIRL,PregnancyStore.INCUBATION_GOO_GIRL);
         }
         else if(this.isHarpy())
         {
            knockUp(PregnancyStore.PREGNANCY_HARPY_EGGS,PregnancyStore.PREGNANCY_HARPY_EGGS,1,1);
            createStatusEffect(StatusEffects.Eggs,Utils.rand(6),0,Utils.rand(3) + 5,0);
         }
         else if(isAlraune())
         {
            knockUp(PregnancyStore.PREGNANCY_ALRAUNE,PregnancyStore.INCUBATION_ALRAUNE);
         }
      }
      
      public function updateBirthedCount() : void
      {
         if(!hasStatusEffect(StatusEffects.Birthed))
         {
            createStatusEffect(StatusEffects.Birthed,1,0,0,0);
         }
         else
         {
            addStatusValue(StatusEffects.Birthed,1,1);
            if(!hasPerk(PerkLib.BroodMother) && statusEffectv1(StatusEffects.Birthed) >= 10)
            {
               EngineCore.outputText("\n<b>You have gained the Brood Mother perk</b> (Pregnancies progress twice as fast as a normal woman\'s).\n");
               createPerk(PerkLib.BroodMother,0,0,0,0);
            }
         }
      }
      
      public function staffOrWoodenMeleeWeapon() : Boolean
      {
         return this.weapon.isStaffType() || this.weaponOff.isStaffType() || this.weapon.isWoodenMelee() || this.weaponOff.isWoodenMelee();
      }
      
      public function checkNaturalOath() : Boolean
      {
         return hasPerk(PerkLib.NaturalOath) && this.armorName == "nothing" && this.shieldName == "nothing" && this.staffOrWoodenMeleeWeapon();
      }
      
      override protected function maxHP_base() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         _loc1_ = super.maxHP_base();
         if(isGargoyle() && Forgefather.material == "granite")
         {
            if(Forgefather.refinement == 0)
            {
               _loc1_ *= 1.15;
            }
            if(Forgefather.refinement == 1)
            {
               _loc1_ *= 1.25;
            }
            if(Forgefather.refinement == 2 || Forgefather.refinement == 3)
            {
               _loc1_ *= 1.35;
            }
            if(Forgefather.refinement >= 4)
            {
               _loc1_ *= 1.5;
            }
         }
         if(hasPerk(PerkLib.SelfImprovement))
         {
            _loc2_ = 1;
            if(hasKeyItem("Upgraded Armor plating 1.0") >= 0)
            {
               _loc2_ += 0.2;
            }
            if(hasKeyItem("Upgraded Armor plating 2.0") >= 0)
            {
               _loc2_ += 0.4;
            }
            if(hasKeyItem("Upgraded Armor plating 3.0") >= 0)
            {
               _loc2_ += 0.6;
            }
            if(hasKeyItem("Upgraded Armor plating 4.0") >= 0)
            {
               _loc2_ += 0.8;
            }
            if(hasKeyItem("Upgraded Armor plating 5.0") >= 0)
            {
               _loc2_ += 1;
            }
            if(hasKeyItem("Upgraded Armor plating 6.0") >= 0)
            {
               _loc2_ += 1.2;
            }
            _loc1_ *= _loc2_;
         }
         if(hasPerk(PerkLib.ElementalBondFlesh) && statusEffectv1(StatusEffects.SummonedElementals) >= 2)
         {
            _loc1_ += maxHP_ElementalBondFleshMulti() * statusEffectv1(StatusEffects.SummonedElementals);
         }
         if(hasPerk(PerkLib.Soulless))
         {
            _loc1_ = Math.round(_loc1_ * 0.5);
         }
         return _loc1_;
      }
      
      override protected function maxLust_base() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = super.maxLust_base();
         if(this.isRace(Races.COW))
         {
            _loc1_ += 50 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(this.isRace(Races.MINOTAUR))
         {
            _loc1_ += 50 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(hasPerk(PerkLib.ElementalBondUrges) && statusEffectv1(StatusEffects.SummonedElementals) >= 2)
         {
            _loc1_ += maxLust_ElementalBondUrgesMulti() * statusEffectv1(StatusEffects.SummonedElementals);
         }
         if(perkv1(IMutationsLib.LactaBovinaOvariesIM) >= 1 && hasVagina())
         {
            _loc1_ += 10 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(perkv1(IMutationsLib.LactaBovinaOvariesIM) >= 3 && hasVagina())
         {
            _loc1_ += 90 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(perkv1(IMutationsLib.MinotaurTesticlesIM) >= 1 && hasCock())
         {
            _loc1_ += 10 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(perkv1(IMutationsLib.MinotaurTesticlesIM) >= 3 && hasCock())
         {
            _loc1_ += 90 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(perkv1(IMutationsLib.HumanOvariesIM) >= 3 && hasVagina() && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 200 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         if(perkv1(IMutationsLib.HumanTesticlesIM) >= 3 && hasCock() && this.racialScore(Races.HUMAN) > 17)
         {
            _loc1_ += 200 * (1 + flags[kFLAGS.NEW_GAME_PLUS_LEVEL]);
         }
         return _loc1_;
      }
      
      public function sadomasochismBoost() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 1;
         if(HP < maxHP() * 0.25)
         {
            _loc1_ += 2;
         }
         if(lust > maxLust() * 0.75)
         {
            _loc1_ += 2;
         }
         return _loc1_;
      }
      
      public function get additionalTransformationChances() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         if(hasPerk(PerkLib.HistoryAlchemist) || hasPerk(PerkLib.PastLifeAlchemist))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.Enhancement))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.Fusion))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.Enchantment))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.Refinement))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.Saturation))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.Perfection))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.Creationism))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.EzekielBlessing))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.TransformationAcclimation))
         {
            _loc1_++;
         }
         if(hasPerk(PerkLib.TransformationResistance) && !hasPerk(PerkLib.TransformationAcclimation))
         {
            _loc1_--;
         }
         if(this.miscjewelryName == "Ezekiel\'s Seal")
         {
            _loc1_ += 3;
         }
         if(this.miscjewelryName2 == "Ezekiel\'s Seal")
         {
            _loc1_ += 3;
         }
         return _loc1_;
      }
      
      public function MutagenBonusCap100() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 20;
         if(hasPerk(PerkLib.Enhancement))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.Fusion))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.Enchantment))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.Refinement))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.Saturation))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.Perfection))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.Creationism))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.TransformationAcclimation))
         {
            _loc1_ += 2;
         }
         if(hasPerk(PerkLib.MutagenMaster))
         {
            _loc1_ += 20;
         }
         if(hasPerk(PerkLib.MutagenGrandmaster))
         {
            _loc1_ += 60;
         }
         if(hasPerk(PerkLib.MunchkinAtGym))
         {
            _loc1_ += 5;
         }
         return _loc1_;
      }
      
      public function GetMutagenBonus(param1:String) : Number
      {
         return buff("Mutagen").getValueOfStatBuff(param1 + ".mult");
      }
      
      public function MutagenBonus(param1:String, param2:Number, param3:Boolean = true, param4:Number = 0) : Boolean
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         _loc5_ = 0.01 * (this.MutagenBonusCap100() + param4);
         if(param2 == 0)
         {
            return false;
         }
         if(param3 && removeCurse(param1,param2,1) > 0)
         {
            return false;
         }
         _loc6_ = this.GetMutagenBonus(param1);
         _loc7_ = param2 > 0 ? 1 : -1;
         _loc8_ = _loc6_ > 0 ? 1 : -1;
         if(_loc7_ == _loc8_ && Math.abs(_loc6_) >= _loc5_)
         {
            return false;
         }
         _loc9_ = _loc7_ * Math.min(Math.abs(_loc7_ * _loc5_ - _loc6_),Math.abs(param2 * 0.01));
         if(param3)
         {
            buff("Mutagen").addStat(param1 + ".mult",_loc9_);
            CoC.instance.mainViewManager.refreshStats();
            CoC.instance.mainViewManager.showStatUp(param1);
         }
         return true;
      }
      
      public function alchemyBonus(param1:String, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         _loc3_ = 0.2;
         if(hasPerk(PerkLib.Enhancement))
         {
            _loc3_ += 0.02;
         }
         if(hasPerk(PerkLib.Fusion))
         {
            _loc3_ += 0.02;
         }
         if(hasPerk(PerkLib.Enchantment))
         {
            _loc3_ += 0.02;
         }
         if(hasPerk(PerkLib.Refinement))
         {
            _loc3_ += 0.02;
         }
         if(hasPerk(PerkLib.Saturation))
         {
            _loc3_ += 0.02;
         }
         if(hasPerk(PerkLib.Perfection))
         {
            _loc3_ += 0.02;
         }
         if(hasPerk(PerkLib.Creationism))
         {
            _loc3_ += 0.02;
         }
         if(hasPerk(PerkLib.TransformationAcclimation))
         {
            _loc3_ += 0.02;
         }
         if(hasPerk(PerkLib.MunchkinAtGym))
         {
            _loc3_ += 0.05;
         }
         if(hasPerk(PerkLib.AlchemicalTolerance))
         {
            _loc3_ += 0.05;
         }
         removeCurse(param1,param2,-2);
         if(buff("Alchemical").getValueOfStatBuff("" + param1 + ".mult") < _loc3_)
         {
            buff("Alchemical").addStat("" + param1 + ".mult",0.01);
            CoC.instance.mainViewManager.refreshStats();
            CoC.instance.mainViewManager.showStatUp(param1);
         }
      }
      
      public function KnowledgeBonus(param1:String, param2:Number) : void
      {
         var _loc3_:Number = NaN;
         _loc3_ = 0.2;
         if(hasPerk(PerkLib.MunchkinAtGym))
         {
            _loc3_ += 0.05;
         }
         removeCurse(param1,param2,-2);
         if(buff("Knowledge").getValueOfStatBuff("" + param1 + ".mult") < _loc3_)
         {
            buff("Knowledge").addStat("" + param1 + ".mult",0.01);
            CoC.instance.mainViewManager.refreshStats();
            CoC.instance.mainViewManager.showStatUp(param1);
         }
      }
      
      public function npcChanceToEncounter() : Number
      {
         if(flags[kFLAGS.GOTTA_CAMP_THEM_ALL_MODE] == 2)
         {
            return 200;
         }
         return 1;
      }
      
      public function BrainMeltBonus() : void
      {
         var _loc1_:Number = NaN;
         _loc1_ = 1;
         if(hasPerk(PerkLib.MindbreakerBrain1toX))
         {
            _loc1_ += 0.5 * perkv1(PerkLib.MindbreakerBrain1toX);
         }
         removeCurse("int",-3);
         removeCurse("wis",-3);
         removeCurse("lib",-3);
         if(buff("Devoured Mind").getValueOfStatBuff("int.mult") < _loc1_)
         {
            buff("Devoured Mind").addStat("int.mult",0.05);
            buff("Devoured Mind").addStat("wis.mult",0.05);
            buff("Devoured Mind").addStat("lib.mult",0.05);
            CoC.instance.mainViewManager.refreshStats();
            CoC.instance.mainViewManager.showStatUp("inte");
            CoC.instance.mainViewManager.showStatUp("wis");
            CoC.instance.mainViewManager.showStatUp("lib");
            this.outputText("Your mind surges with newfound knowledge, your brain expanding slightly from the stolen information. You orgasm in sympathy with this new added knowledge.");
         }
         else
         {
            this.outputText("Sadly as much as you try to extract new knowledge from your victims brain there\'s only so few to be had… " + "that Mareth is filled with idiots doesn\'t help that." + " Despite draining your victim into something about as smart as a mineral you fail to extract anything noteworthy.");
         }
      }
      
      public function purifyDemonBonus() : void
      {
         this.outputText("As the demon corpse falls down onto the ground you lift your hand and begin to disintegrate the body so as not to leave any lingering trace of its corruption onto the world. While you pack the ability to restore the souls it has consumed you can consume the fiends own body as nourishment and growth for your own power. Thus the demon shall still serve the cycle. As the creature power is converted to newfound strength you sigh in relief thinking this one won\'t corrupt the order any longer.[pg]");
         buff("Purifier").addStat("int.mult",0.02);
         buff("Purifier").addStat("wis.mult",0.02);
      }
      
      public function QueenOfTheForestDemonBonus() : void
      {
         this.outputText("As the demon corpse falls down onto the ground you lift your hand and begin to disintegrate the body so as not to leave any lingering trace of its corruption onto the world. While you pack the ability to restore the souls it has consumed you can consume the fiends own body as nourishment and growth for your own power. Thus the demon shall still serve the cycle. As the creature power is converted to newfound strength you sigh in relief thinking this one won\'t corrupt the order any longer.[pg]");
         buff("Purifier").addStat("spellpower",0.01);
      }
      
      public function QueenOfTheForestGladeBonus() : void
      {
         this.outputText("As the demon corpse falls down onto the ground you lift your hand and begin to disintegrate the body so as not to leave any lingering trace of its corruption onto the world. While you pack the ability to restore the souls it has consumed you can consume the fiends own body as nourishment and growth for your own power. Thus the demon shall still serve the cycle. As the creature power is converted to newfound strength you sigh in relief thinking this one won\'t corrupt the order any longer.[pg]");
         buff("Purifier").addStat("spellpower",0.1);
      }
      
      public function ElfSistersBonus() : void
      {
         var _loc1_:Number = NaN;
         _loc1_ = (WoodElves.ConvertedSisters + WoodElves.ConvertedHerms) * 0.01;
         while(buff("Elf Sisters").getValueOfStatBuff("int.mult") < _loc1_)
         {
            buff("Elf Sisters").addStat("str.mult",0.05);
            buff("Elf Sisters").addStat("tou.mult",0.05);
            buff("Elf Sisters").addStat("spe.mult",0.05);
            buff("Elf Sisters").addStat("int.mult",0.05);
            buff("Elf Sisters").addStat("wis.mult",0.05);
            buff("Elf Sisters").addStat("lib.mult",0.05);
            CoC.instance.mainViewManager.refreshStats();
            CoC.instance.mainViewManager.showStatUp("str");
            CoC.instance.mainViewManager.showStatUp("tou");
            CoC.instance.mainViewManager.showStatUp("spe");
            CoC.instance.mainViewManager.showStatUp("inte");
            CoC.instance.mainViewManager.showStatUp("wis");
            CoC.instance.mainViewManager.showStatUp("lib");
            setPerkValue(PerkLib.OneWiththeForest,1,_loc1_ * 100);
            if(_loc1_ * 100 >= 10)
            {
               setPerkValue(PerkLib.OneWiththeForest,2,Math.round((_loc1_ * 100 - 5) * 0.1));
            }
         }
      }
      
      public function DominantAlphaBonus() : void
      {
         var _loc1_:Number = NaN;
         _loc1_ = SceneLib.camp.submissivesAtCampCount() * 0.02;
         while(buff("Dominant Alpha").getValueOfStatBuff("int.mult") < _loc1_)
         {
            buff("Dominant Alpha").addStat("str.mult",0.02);
            buff("Dominant Alpha").addStat("tou.mult",0.02);
            buff("Dominant Alpha").addStat("spe.mult",0.02);
            buff("Dominant Alpha").addStat("int.mult",0.02);
            buff("Dominant Alpha").addStat("wis.mult",0.02);
            buff("Dominant Alpha").addStat("lib.mult",0.02);
            CoC.instance.mainViewManager.refreshStats();
            CoC.instance.mainViewManager.showStatUp("str");
            CoC.instance.mainViewManager.showStatUp("tou");
            CoC.instance.mainViewManager.showStatUp("spe");
            CoC.instance.mainViewManager.showStatUp("inte");
            CoC.instance.mainViewManager.showStatUp("wis");
            CoC.instance.mainViewManager.showStatUp("lib");
         }
         if(hasStatusEffect(StatusEffects.DominantAlpha) && statusEffectv1(StatusEffects.DominantAlpha) > 1 && buff("Dominant Alpha").getValueOfStatBuff("str") < 200)
         {
            buff("Dominant Alpha").addStat("str",200);
         }
      }
      
      public function VenomWebCost() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 5;
         if(hasPerk(PerkLib.ImprovedVenomGlandEx))
         {
            _loc1_--;
         }
         if(hasPerk(PerkLib.ImprovedVenomGlandSu))
         {
            _loc1_ += 2;
         }
         return _loc1_;
      }
      
      override public function looksFemale() : Boolean
      {
         switch(flags[kFLAGS.MALE_OR_FEMALE])
         {
            case 1:
               return false;
            case 2:
               return true;
            default:
               return super.looksFemale();
         }
      }
      
      public function perksCountForMergedOnes() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         if(hasStatusEffect(StatusEffects.MergedPerksCount))
         {
            _loc1_ += statusEffectv1(StatusEffects.MergedPerksCount);
         }
         return _loc1_;
      }
      
      public function npcsThatLeaveSoullessPC() : void
      {
         if(hasStatusEffect(StatusEffects.PureCampJojo) && flags[kFLAGS.JOJO_BIMBO_STATE] != 3)
         {
            removeStatusEffect(StatusEffects.JojoNightWatch);
            removeStatusEffect(StatusEffects.PureCampJojo);
            JojoScene.monk = 1;
         }
         if(flags[kFLAGS.AMILY_FOLLOWER] == 1)
         {
            flags[kFLAGS.AMILY_FOLLOWER] = 0;
            flags[kFLAGS.AMILY_CORRUPT_FLIPOUT] = 1;
            flags[kFLAGS.AMILY_WARNING] = 1;
            flags[kFLAGS.AMILY_VILLAGE_ENCOUNTERS_DISABLED] = 0;
            if(hasStatusEffect(StatusEffects.CombatFollowerAmily))
            {
               removeStatusEffect(StatusEffects.CombatFollowerAmily);
            }
            if(flags[kFLAGS.PLAYER_COMPANION_1] == "Amily")
            {
               flags[kFLAGS.PLAYER_COMPANION_1] = "";
            }
            if(flags[kFLAGS.PLAYER_COMPANION_2] == "Amily")
            {
               flags[kFLAGS.PLAYER_COMPANION_2] = "";
            }
            if(flags[kFLAGS.PLAYER_COMPANION_3] == "Amily")
            {
               flags[kFLAGS.PLAYER_COMPANION_3] = "";
            }
         }
         if(flags[kFLAGS.KIHA_FOLLOWER] > 0)
         {
            flags[kFLAGS.KIHA_CORRUPTION_BITCH] = 1;
            if(hasStatusEffect(StatusEffects.CombatFollowerKiha))
            {
               removeStatusEffect(StatusEffects.CombatFollowerKiha);
            }
            if(flags[kFLAGS.PLAYER_COMPANION_1] == "Kiha")
            {
               flags[kFLAGS.PLAYER_COMPANION_1] = "";
            }
            if(flags[kFLAGS.PLAYER_COMPANION_2] == "Kiha")
            {
               flags[kFLAGS.PLAYER_COMPANION_2] = "";
            }
            if(flags[kFLAGS.PLAYER_COMPANION_3] == "Kiha")
            {
               flags[kFLAGS.PLAYER_COMPANION_3] = "";
            }
         }
      }
      
      override public function modStats(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number, param8:Number, param9:Number, param10:Boolean) : void
      {
         if(flags[kFLAGS.EASY_MODE_ENABLE_FLAG] == 1 && param8 > 0 && param10)
         {
            param8 /= 10;
         }
         if(game.oldStats.oldStr == 0)
         {
            game.oldStats.oldStr = str;
            game.oldStats.oldTou = tou;
            game.oldStats.oldSpe = spe;
            game.oldStats.oldInte = inte;
            game.oldStats.oldWis = wis;
            game.oldStats.oldLib = lib;
            game.oldStats.oldSens = sens;
            game.oldStats.oldCor = cor;
            game.oldStats.oldHP = HP;
            game.oldStats.oldLust = lust;
            game.oldStats.oldFatigue = fatigue;
            game.oldStats.oldSoulforce = soulforce;
            game.oldStats.oldHunger = this.hunger;
         }
         if(param10)
         {
            if(hasPerk(PerkLib.FutaFaculties) || hasPerk(PerkLib.BimboBrains) || hasPerk(PerkLib.BroBrains) || hasPerk(PerkLib.GentleGiant))
            {
               if(param4 > 0)
               {
                  param4 /= 2;
               }
               if(param4 < 0)
               {
                  param4 *= 2;
               }
            }
            if(hasPerk(PerkLib.FutaForm) || hasPerk(PerkLib.BimboBody) || hasPerk(PerkLib.BroBody))
            {
               if(param6 > 0)
               {
                  param6 *= 2;
               }
               if(param6 < 0)
               {
                  param6 /= 2;
               }
            }
            if(hasPerk(PerkLib.ChiReflowLust) && param6 > 0)
            {
               param6 *= UmasShop.NEEDLEWORK_LUST_LIBSENSE_MULTI;
            }
            if(hasPerk(PerkLib.ChiReflowLust) && param7 > 0)
            {
               param7 *= UmasShop.NEEDLEWORK_LUST_LIBSENSE_MULTI;
            }
            param8 *= 1 + this.newGamePlusMod() * 0.2;
            if(param8 > 0 && param10)
            {
               param8 *= EngineCore.lustPercent() / 100;
            }
            if(param6 > 0 && hasPerk(PerkLib.PurityBlessing))
            {
               param6 *= 0.75;
            }
            if(param9 > 0 && hasPerk(PerkLib.PurityBlessing))
            {
               param9 *= 0.5;
            }
            if(param9 > 0 && this.shield == game.shields.PRIDWEN)
            {
               param9 *= 0.5;
            }
            if(param9 > 0 && hasPerk(PerkLib.PureAndLoving))
            {
               param9 *= 0.75;
            }
            if(param9 > 0 && this.weapon == game.weapons.HNTCANE)
            {
               param9 *= 0.5;
            }
            if(hasPerk(PerkLib.AscensionMoralShifter))
            {
               param9 *= 1 + perkv1(PerkLib.AscensionMoralShifter) * 0.2;
            }
            if(hasPerk(PerkLib.Lycanthropy))
            {
               param9 *= 1.2;
            }
            if(hasPerk(PerkLib.Vulpesthropy))
            {
               param9 *= 0.8;
            }
            if(hasStatusEffect(StatusEffects.BlessingOfDivineFera))
            {
               param9 *= 2;
            }
            if(sens > 50 && param7 > 0)
            {
               param7 /= 2;
            }
            if(sens > 75 && param7 > 0)
            {
               param7 /= 2;
            }
            if(sens > 90 && param7 > 0)
            {
               param7 /= 2;
            }
            if(sens > 50 && param7 < 0)
            {
               param7 *= 2;
            }
            if(sens > 75 && param7 < 0)
            {
               param7 *= 2;
            }
            if(sens > 90 && param7 < 0)
            {
               param7 *= 2;
            }
            if(hasPerk(PerkLib.Strong))
            {
               param1 += param1 * perkv1(PerkLib.Strong);
            }
            if(hasPerk(PerkLib.Tough))
            {
               param2 += param2 * perkv1(PerkLib.Tough);
            }
            if(hasPerk(PerkLib.Fast))
            {
               param3 += param3 * perkv1(PerkLib.Fast);
            }
            if(hasPerk(PerkLib.Smart))
            {
               param4 += param4 * perkv1(PerkLib.Smart);
            }
            if(hasPerk(PerkLib.Wise))
            {
               param5 += param5 * perkv1(PerkLib.Wise);
            }
            if(hasPerk(PerkLib.Lusty))
            {
               param6 += param6 * perkv1(PerkLib.Lusty);
            }
            if(hasPerk(PerkLib.Sensitive))
            {
               param7 += param7 * perkv1(PerkLib.Sensitive);
            }
         }
         super.modStats(param1,param2,param3,param4,param5,param6,param7,param8,param9,false);
         if(param8 != 0)
         {
            this.raijuSuperchargedCheck();
            this.checkFinalCandle();
         }
         if(!this.isRace(Races.RAIJU,2) && !this.isRace(Races.THUNDERBIRD) && !this.isRace(Races.KIRIN) && statStore.hasBuff("Supercharged"))
         {
            statStore.removeBuffs("Supercharged");
         }
         if(hasStatusEffect(StatusEffects.FinalCandle) && !this.isRaceCached(Races.SALAMANDER,2) && !this.isRaceCached(Races.MOUSE,3) && !this.isRaceCached(Races.HELLCAT,2) && !this.isRaceCached(Races.FIRESNAILS))
         {
            this.outputText("Sexually sated, your burning body finally calms down returning to a more tolerable yet still melting temperature. <b>You are no longer in the Final Candle state!</b>\n\n");
            removeStatusEffect(StatusEffects.FinalCandle);
         }
         EngineCore.showUpDown();
         EngineCore.statScreenRefresh();
      }
      
      public function get XPMultiplier() : Number
      {
         var _loc1_:Number = NaN;
         _loc1_ = 1;
         return _loc1_ + this.itemEffectPower(IELib.BonusXp) / 100;
      }
      
      public function get minFem() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         _loc1_ = 0;
         if(!hasPerk(PerkLib.Androgyny))
         {
            if(gender == 0 || gender == 3)
            {
               _loc1_ = 20;
            }
            if(gender == 2)
            {
               _loc1_ = 30;
            }
         }
         _loc2_ = this.itemEffectPower(IELib.MinFem);
         return Math.min(Math.max(_loc1_,_loc2_),50);
      }
      
      public function get maxFem() : Number
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         _loc1_ = 100;
         if(!hasPerk(PerkLib.Androgyny))
         {
            if(gender == 0 || gender == 3)
            {
               _loc1_ = 75;
            }
            if(gender == 1)
            {
               _loc1_ = 70;
            }
         }
         _loc2_ = 100 - this.itemEffectPower(IELib.MaxFem);
         return Math.max(Math.min(_loc1_,_loc2_),50);
      }
      
      public function modFem(param1:Number, param2:Number = 1) : String
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:Number = NaN;
         var _loc6_:Boolean = false;
         _loc3_ = "";
         _loc4_ = faceDesc();
         _loc5_ = femininity;
         _loc6_ = false;
         if(param1 == femininity)
         {
            return "";
         }
         if(param1 < femininity && param1 <= 50)
         {
            femininity -= param2;
            if(femininity < param1)
            {
               femininity = param1;
            }
         }
         if(param1 > femininity && param1 >= 50)
         {
            femininity += param2;
            if(femininity > param1)
            {
               femininity = param1;
            }
         }
         _loc3_ += this.fixFemininity();
         _loc6_ = _loc5_ != femininity;
         if(!_loc6_)
         {
            return "";
         }
         if(_loc4_ != faceDesc())
         {
            if(param1 > _loc5_)
            {
               _loc3_ += "\n\n<b>Your facial features soften as your body becomes more feminine. (+" + param2 + ")</b>";
            }
            if(param1 < _loc5_)
            {
               _loc3_ += "\n\n<b>Your facial features harden as your body becomes more masculine. (+" + param2 + ")</b>";
            }
         }
         else if(param1 > _loc5_)
         {
            _loc3_ += "\n\nThere\'s a tingling in your [face] as it changes imperceptibly towards being more feminine. (+" + param2 + ")";
         }
         else if(param1 < _loc5_)
         {
            _loc3_ += "\n\nThere\'s a tingling in your [face] as it changes imperciptibly towards being more masculine. (+" + param2 + ")";
         }
         return _loc3_;
      }
      
      public function fixFemininity() : String
      {
         var _loc1_:String = null;
         _loc1_ = "";
         if(femininity < this.minFem)
         {
            _loc1_ += "\n<b>Your [face] become a little bit softer from your body\'s changing hormones.";
            _loc1_ += "</b>\n";
            femininity = this.minFem;
         }
         else if(femininity > this.maxFem)
         {
            _loc1_ += "\n<b>You find your [face] loses a little bit of its former female beauty due to your body\'s changing hormones.</b>\n";
            femininity = this.maxFem;
         }
         return _loc1_;
      }
      
      public function displayFinalGameDifficulty() : void
      {
         this.outputText("<b>Final game difficulty:</b>");
         if(flags[kFLAGS.GAME_DIFFICULTY] == 0)
         {
            this.outputText("\n[font-olive]Anal-easy that even every Fursona out there can play (Easy)[/font]");
         }
         else if(flags[kFLAGS.GAME_DIFFICULTY] == 1)
         {
            this.outputText("\n[font-olive]Normally it\'s should be Normal here so... it\'s N.O.R.M.A.L. (Normal)[/font]");
         }
         else if(flags[kFLAGS.GAME_DIFFICULTY] == 2)
         {
            this.outputText("\n[font-dred]As in far far away galaxys they say: That where the fun begins (Hard)[/font]");
         }
         else if(flags[kFLAGS.GAME_DIFFICULTY] == 3)
         {
            this.outputText("\n[font-red]They see Hard\'in They Hatin (Nightmare)[/font]");
         }
         else if(flags[kFLAGS.GAME_DIFFICULTY] == 4)
         {
            this.outputText("\n[font-red]So now... neither death from starving, accumulated wrath inhibiting spellcasting nor internal mutations will stop you? Now, let\'s take things to the next level. (Extreme)[/font]");
         }
         else if(flags[kFLAGS.GAME_DIFFICULTY] == 5)
         {
            this.outputText("\n[font-lred]It\'s time to grace you with ancient blessing: GIT GUD (Inferno)[/font]");
         }
         else if(flags[kFLAGS.GAME_DIFFICULTY] == 6)
         {
            this.outputText("\n[font-lred]Thoughts are in my head");
            this.outputText("\nFilling up with Dread");
            this.outputText("\nNo, I\'m not violent");
            this.outputText("\nBut I\'ve got some evil inside me, me (Metroid Dread)[/font]");
         }
         else if(flags[kFLAGS.GAME_DIFFICULTY] == 7)
         {
            this.outputText("\n[font-pink]Are you \'Courting Death\' since you \'Had eyes but not seen Mt. Tai?\' Worry not as there are enough \'Arrogant Young Masters\' and Mistresses for everyone to get a piece of Champion. (Xianxia MC)[/font]");
         }
         else if(flags[kFLAGS.GAME_DIFFICULTY] == 8)
         {
            this.outputText("\n[font-pink]Son Wukong would be proud of you. Thats because you\'re going to need a lot of protagonist plot armor bullshit in order to get through this ordeal! (Xianxia Ascended MC)[/font]");
         }
         this.outputText("<i>Each option that increase difficutly rating above when it\'s not completly turned off: Primary Difficulty, Secondary Stats Modifier, Elite/Champion/Boss Modifier, Hunger/Realistic Mode Modifier, Hardcore Modifier</i>");
      }
      
      public function raijuSuperchargedCheck() : void
      {
         var _loc1_:Number = NaN;
         if((this.isRace(Races.RAIJU,2) || this.isRace(Races.THUNDERBIRD) || this.isRace(Races.KIRIN)) && lust100 >= 75)
         {
            if(!statStore.hasBuff("Supercharged"))
            {
               _loc1_ = 1;
               if(perkv1(IMutationsLib.RaijuCathodeIM) >= 3)
               {
                  _loc1_ *= 2;
               }
               statStore.replaceBuffObject({"spe.mult":Math.round(speStat.mult.value) * _loc1_},"Supercharged",{"text":"Supercharged!"});
               CoC.instance.mainViewManager.refreshStats();
               CoC.instance.mainViewManager.showStatUp("spe");
               this.outputText("\n\nAs your bottled up voltage ramps up you begin to lose yourself to lust turning increasingly feral as your overwhelming need to discharge override any rational thinking. FUCK… you need someone to fuck that voltage out of you!");
               if(game.inCombat)
               {
                  this.outputText(" [themonster] gulps as [monster he] see\'s your lust crazed expression. Should you win [he] won\'t get off the hook so easily!");
               }
               this.outputText("\n\n<b>You entered the supercharged state!</b>\n\n");
            }
            if(lust100 >= 100 && !hasPerk(PerkLib.WhatIsReality))
            {
               lust = maxLust() * 99 / 100;
            }
         }
      }
      
      public function checkFinalCandle() : void
      {
         if(!hasStatusEffect(StatusEffects.FinalCandle) && (this.isRaceCached(Races.SALAMANDER,2) || this.isRaceCached(Races.MOUSE,3) || this.isRaceCached(Races.HELLCAT,2) || this.isRaceCached(Races.FIRESNAILS)) && lust100 >= 75)
         {
            this.outputText("As your lust spikes out of control so does your body temperature as you begin to burn out, literally. You’re now so hot people could grill meat on your skin if they wanted and you need sex right here and now! <b>You’ve entered the Final Candle state!</b>\n\n");
            createStatusEffect(StatusEffects.FinalCandle,0,0,0,0);
         }
      }
      
      public function hasCombatAura() : Boolean
      {
         return this.isRaceCached(Races.APOPHIS) || this.isRaceCached(Races.DRACULA) || Forgefather.lethiciteEaten || Forgefather.purePearlEaten || hasPerk(PerkLib.ArousingAura) || hasPerk(PerkLib.AuraOfCorruption) || hasPerk(PerkLib.AuraOfPurity) || hasPerk(PerkLib.AlrauneNectar) || hasPerk(PerkLib.JobPsychic) || hasPerk(PerkLib.WintersGrasp) || hasPerk(PerkLib.PheromoneCloud) || hasPerk(PerkLib.SagittariusAuraOfDominance) || hasPerk(PerkLib.IceQueenGown) && this.isRaceCached(Races.YUKIONNA);
      }
      
      override public function takeLustDamage(param1:Number, param2:Boolean = false, param3:Boolean = true) : Number
      {
         var _loc4_:Number = NaN;
         _loc4_ = super.takeLustDamage(param1,param2,param3);
         if(perkv1(IMutationsLib.MyconidSporeIM) >= 2 && hasStatusEffect(StatusEffects.SporeCloud))
         {
            param1 = Math.round(param1 * 1.5);
         }
         if(perkv1(IMutationsLib.DiabolicMindIM) >= 2)
         {
            param1 = Math.round(param1 * (1 - 0.15 * (perkv1(IMutationsLib.DiabolicMindIM) - 1)));
         }
         if(perkv1(IMutationsLib.DiamondMindIM) >= 2)
         {
            param1 = Math.round(param1 * (1 - 0.15 * (perkv1(IMutationsLib.DiamondMindIM) - 1)));
         }
         if(hasPerk(PerkLib.Ethereal) && this.armor == game.armors.FUNERSH)
         {
            param1 *= 2;
         }
         this.raijuSuperchargedCheck();
         this.checkFinalCandle();
         EngineCore.statScreenRefresh();
         return _loc4_;
      }
      
      public function knownAbilities() : Array
      {
         return CombatAbilities.ALL.filter(function(param1:CombatAbility, param2:int, param3:Array):Boolean
         {
            return CombatAbility.isKnownForPlayer(param1);
         });
      }
      
      public function knownAbilitiesOfClass(param1:Class) : Array
      {
         var klass:Class = param1;
         return CombatAbilities.ALL.filter(function(param1:CombatAbility, param2:int, param3:Array):Boolean
         {
            return param1 is klass && CombatAbility.isKnownForPlayer(param1);
         });
      }
      
      public function hasknownAbilities() : Boolean
      {
         return CombatAbilities.ALL.some(function(param1:CombatAbility, param2:int, param3:Array):Boolean
         {
            return CombatAbility.isKnownForPlayer(param1);
         });
      }
      
      public function hasknownAbilitiesOfClass(param1:Class) : Boolean
      {
         var klass:Class = param1;
         return CombatAbilities.ALL.some(function(param1:CombatAbility, param2:int, param3:Array):Boolean
         {
            return param1 is klass && CombatAbility.isKnownForPlayer(param1);
         });
      }
      
      public function resetCooldowns(param1:Boolean = false) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.cooldowns.length)
         {
            if(param1 || this.cooldowns[_loc2_] != -2)
            {
               this.cooldowns[_loc2_] = 0;
            }
            _loc2_++;
         }
      }
      
      public function resetDurations() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < this.durations.length)
         {
            this.durations[_loc1_] = 0;
            _loc1_++;
         }
      }
   }
}

namespace namespace1 = "classes:CoC";
