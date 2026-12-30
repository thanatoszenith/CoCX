package classes.Scenes
{
   import classes.*;
   import classes.BodyParts.Antennae;
   import classes.BodyParts.Arms;
   import classes.BodyParts.Beard;
   import classes.BodyParts.BodyMaterial;
   import classes.BodyParts.Claws;
   import classes.BodyParts.Ears;
   import classes.BodyParts.Eyes;
   import classes.BodyParts.Face;
   import classes.BodyParts.Gills;
   import classes.BodyParts.Hair;
   import classes.BodyParts.Horns;
   import classes.BodyParts.LowerBody;
   import classes.BodyParts.RearBody;
   import classes.BodyParts.Skin;
   import classes.BodyParts.Tail;
   import classes.BodyParts.Tongue;
   import classes.BodyParts.Wings;
   import classes.GlobalFlags.kACHIEVEMENTS;
   import classes.IMutations.IMutationsLib;
   import classes.GlobalFlags.kFLAGS;
   import classes.Items.Armor;
   import classes.Items.Consumable;
   import classes.Items.Consumables.HairDye;
   import classes.Items.Dynamic.DynamicArmor;
   import classes.Items.Dynamic.DynamicWeapon;
   import classes.Items.DynamicItems;
   import classes.Items.EnchantmentType;
   import classes.Items.FlyingSwords;
   import classes.Items.HeadJewelry;
   import classes.Items.ItemConstants;
   import classes.Items.Jewelry;
   import classes.Items.MiscJewelry;
   import classes.Items.Shield;
   import classes.Items.Undergarment;
   import classes.Items.Weapon;
   import classes.Items.WeaponRange;
   import classes.Parser.Parser;
   import classes.Scenes.NPCs.JojoScene;
   import classes.Scenes.NPCs.ZenniScene;
   import classes.Scenes.Combat.CombatAbility;
   import classes.Transformations.PossibleEffect;
   import classes.Transformations.Transformation;
   import classes.internals.EnumValue;
   import coc.view.Block;
   import coc.view.ButtonDataList;
   import coc.view.Color;
   import coc.view.MainView;
   import com.bit101.components.ComboBox;
   import com.bit101.components.InputText;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.TextEvent;
   import flash.utils.describeType;
   
   public class DebugMenu extends BaseContent
   {
      
      private static const COLOR_CONSTANTS:Array = ["albino","aqua","ashen","auburn","black","blond","blonde","blood-red","blue","bronzed","brown","caramel","cerulean","chocolate","crimson","crystal","dark","dusky","ebony","emerald","fair","golden","gray","green","indigo","light","light pink","mahogany","metallic","midnight","olive","orange","peach","pink","purple","red","russet","sable","sanguine","silky","silver","tan","tawny","turquoise","white","yellow","aphotic blue-black","ashen grayish-blue","creamy-white","crimson platinum","dark blue","dark gray","dark green","deep blue","deep red","ghostly pale","glacial white","golden blonde","grayish-blue","iridescent gray","leaf green","light blonde","light blue","light gray","light green","light grey","light purple","lime green","mediterranean-toned","metallic golden","metallic silver","midnight black","milky white","pale white","pale yellow","pinkish purple","platinum blonde","platinum crimson","platinum-blonde","purplish-black","quartz white","reddish-orange"
      ,"rough gray","immaculate white","royal purple","dark purple","sandy blonde","sandy brown","sandy-blonde","shiny black","silver blonde","silver-white","snow white","blazing red","yellowish-green","black and yellow","white and black","pure blue","neon blue","pale purple","eldritch green"];
      
      private static const SKIN_ADJ_CONSTANTS:Array = ["(none)","tough","smooth","rough","sexy","freckled","glistering","shiny","slimy","goopey","latex","rubber"];
      
      private static const SKIN_DESC_CONSTANTS:Array = ["(default)","covering","feathers","hide","shell","plastic","skin","fur","scales","bark","stone","chitin"];
      
      private static const SKIN_COVERAGE_CONSTANTS:Array = [{
         "data":Skin.COVERAGE_NONE,
         "label":"NONE (0)"
      },{
         "data":Skin.COVERAGE_LOW,
         "label":"LOW (1, partial)"
      },{
         "data":Skin.COVERAGE_MEDIUM,
         "label":"MEDIUM (2, mixed)"
      },{
         "data":Skin.COVERAGE_HIGH,
         "label":"HIGH (3, full)"
      },{
         "data":Skin.COVERAGE_COMPLETE,
         "label":"COMPLETE (4, full+face)"
      }];
      
      private static const HAIR_LENGTH_CONSTANTS:Array = [0,0.5,1,2,4,8,12,24,32,40,64,72];
      
      private static const HORN_COUNT_CONSTANTS:Array = [0,1,2,3,4,5,6,8,10,12,16,20];
      
      private static const BEARD_LENGTH_CONSTANTS:Array = [0,0.1,0.3,2,4,8,12,16,32,64];
      
      private static const TAIL_COUNT_CONSTANTS:Array = [0,1,2,3,4,5,6,7,8,9,10,16];
      
      private static const WING_DESC_CONSTANTS:Array = ["(none)","non-existent","tiny hidden","huge","small","giant dragonfly","large bee-like","small bee-like","large, feathered","fluffy feathery","large white feathered","large crimson feathered","large, bat-like","two large pairs of bat-like","imp","small black faerie wings","large, draconic","large, majestic draconic","small, draconic","large manticore-like","small manticore-like","large mantis-like","small mantis-like"];
      
      private static const LEG_COUNT_CONSTANTS:Array = [1,2,4,6,8,10,12,16];
      
      public var setArrays:Boolean = false;
      
      public var weaponArray:Array = [];
      
      public var shieldArray:Array = [];
      
      public var armourArray:Array = [];
      
      public var undergarmentArray:Array = [];
      
      public var accessoryArray:Array = [];
      
      public var transformativeArray:Array = [];
      
      public var consumableArray:Array = [];
      
      public var dyeArray:Array = [];
      
      public var materialArray:Array = [];
      
      public var rareArray:Array = [];
      
      public var testArray:Array = [];
      
      private var selectedScene:*;
      
      private var itemParamsBlock:Block;
      
      private var oldColor:String = "";
      
      private var pickerMode:String = "skin";
      
      private var bodyEditorControls:Block;
      
      private var bodyPartEditorBack:Function = null;
      
      public var lightsOutVictoryFunction:Function;
      
      public var lightsOutFailureFunction:Function;
      
      public var lightsArray:Array;
      
      public function DebugMenu()
      {
         super();
      }
      
      public function accessDebugMenu() : void
      {
         LogProfilingReport();
         if(!CoC.instance.inCombat)
         {
            hideMenus();
            mainView.nameBox.visible = false;
            mainView.nameBox.text = "";
            mainView.nameBox.maxChars = 16;
            mainView.nameBox.restrict = null;
            mainView.nameBox.width = 140;
            clearOutput();
            outputText("Welcome to the super secret debug menu!");
            menu();
            addButton(0,"Spawn Items",this.itemSpawnMenu).hint("Spawn any items of your choice, including items usually not obtainable through gameplay.");
            addButton(1,"Change Stats",this.statChangeMenu).hint("Change your core stats.");
            addButton(2,"Flag Editor",this.flagEditor).hint("Edit any flag. \n\nCaution: This might screw up your save!");
            addButton(3,"Reset NPC",this.resetNPCMenu).hint("Choose a NPC to reset.");
            addButton(6,"MeaninglessCorr",this.toggleMeaninglessCorruption).hint("Toggles the Meaningless Corruption flag. If enabled, most corruption requirements are disabled for scenes.");
            if(player.isPregnant())
            {
               addButton(4,"Abort Preg",this.abortPregnancy);
            }
            addButton(5,"DumpEffects",this.dumpEffectsMenu).hint("Display your status effects");
            addButton(7,"HACK STUFFZ",this.styleHackMenu).hint("H4X0RZ");
            addButton(8,"Test Scene",this.testScene);
            addButton(9,"Test Tf",this.testTfMenu);
            addButton(10,"Debug set var",this.debugSetVarMenu);
            addButton(11,"Perfected Chimera Tests",this.zenniDebugMenu).hint("Dedicated Zenni test controls, scenario presets, and campaign checkpoints.");
            CONFIG::debug
            {
               addButton(12,"All Unlocks",this.unlockAllPerksAbilitiesAchievements).hint("Grant every registered perk, expose every combat ability, and unlock every defined achievement. Debug use only.");
            }
            addButton(14,"Exit",playerMenu);
         }
         if(CoC.instance.inCombat)
         {
            clearOutput();
            outputText("You raise the wand and give it a twirl but nothing happens. Seems like it only works when you\'re not in the middle of a battle.");
            doNext(playerMenu);
         }
      }

      CONFIG::debug
      {
         private function unlockAllPerksAbilitiesAchievements() : void
         {
            var perkType:PerkType;
            var perkCount:int = 0;
            var achievementId:int;
            var library:Object;
            var initializedJobs:Array;
            var initializedMutationCatalog:IMutationPerkType;

            clearOutput();
            // Initialize the central perk and mutation catalogs before reading the shared registry.
            initializedJobs = PerkLib.ALL_JOBS;
            initializedMutationCatalog = IMutationsLib.MutationsTemplateIM;
            for each(perkType in initializedJobs)
            {
               if(!player.hasPerk(perkType))
               {
                  player.createPerk(perkType,perkType.defaultValue1,perkType.defaultValue2,perkType.defaultValue3,perkType.defaultValue4);
                  if(player.hasPerk(perkType))
                  {
                     perkCount++;
                  }
               }
            }
            library = PerkType.getPerkLibrary();
            for each(perkType in library)
            {
               if(!player.hasPerk(perkType))
               {
                  player.createPerk(perkType,perkType.defaultValue1,perkType.defaultValue2,perkType.defaultValue3,perkType.defaultValue4);
                  if(player.hasPerk(perkType))
                  {
                     perkCount++;
                  }
               }
            }

            CombatAbility.debugUnlockAllAbilities = true;
            for(achievementId = 0; achievementId <= kACHIEVEMENTS.UNKNOWN_ACHIEVEMENT_455; achievementId++)
            {
               achievements[achievementId] = 1;
            }
            CoC.instance.saves.savePermObject(false);

            outputText("All registered perks are now on your character. All combat abilities are available in debug menus, and every defined achievement has been unlocked. Added " + perkCount + " perks.");
            doNext(this.accessDebugMenu);
         }
      }
      
      public function debugVarSet(param1:String, param2:String, param3:String) : Boolean
      {
         if(!BaseContent[param1].hasOwnProperty(param2))
         {
            outputText("Invalid " + param1 + "or" + param2);
            return false;
         }
         BaseContent[param1][param2] = param3;
         return true;
      }
      
      public function debugVarParse(param1:String = null) : Boolean
      {
         if(param1 == null)
         {
            param1 = mainView.nameBox.text;
         }
         if(param1 == "")
         {
            return false;
         }
         mainView.nameBox.visible = false;
         mainView.nameBox.text = "";
         var _loc2_:RegExp = /[.=]/;
         var _loc3_:Array = param1.split(_loc2_);
         outputText("\n\n" + param1 + " became " + _loc3_[0] + ", " + _loc3_[1] + ", " + _loc3_[2] + ".");
         return this.debugVarSet(_loc3_[0],_loc3_[1],_loc3_[2]);
      }
      
      private function debugSetVarMenu() : void
      {
         clearOutput();
         mainView.nameBox.visible = true;
         mainView.nameBox.width = 165;
         mainView.nameBox.x = mainView.mainText.x + 5;
         mainView.nameBox.y = mainView.mainText.y + 3 + mainView.mainText.textHeight;
         mainView.nameBox.text = "";
         mainView.nameBox.maxChars = 999;
         mainView.nameBox.restrict = null;
         outputText("\n\n\n\n\nThis is not intelligent, please use the format: obj.var=val\n" + "For example, player.XP=10\nValues are <b>case-sensitive</b> and basically only strings or numbers.\n" + "Note that values may not visibly update until a refresh is called in some way.\n");
         menu();
         addButton(0,"Enter",this.debugVarParse);
         addButton(1,"Cancel",this.accessDebugMenu);
         addButton(2,"Refresh",this.debugSetVarMenu);
      }
      
      private function dumpEffectsMenu() : void
      {
         var _loc1_:StatusEffectClass = null;
         clearOutput();
         for each(_loc1_ in player.statusEffects)
         {
            outputText("\'" + _loc1_.stype.id + "\': " + _loc1_.value1 + " " + _loc1_.value2 + " " + _loc1_.value3 + " " + _loc1_.value4 + "\n");
         }
         doNext(playerMenu);
      }
      
      private function testScene(param1:* = null) : void
      {
         var linkhandler:Function = null;
         var selected:* = param1;
         var getFun:Function = function(param1:String, param2:*):void
         {
            var _loc5_:XML = null;
            var _loc6_:* = undefined;
            var _loc3_:XML = describeType(param2);
            var _loc4_:Array = [];
            for each(_loc5_ in _loc3_[param1])
            {
               _loc4_.push(_loc5_);
            }
            _loc4_.sortOn("@name");
            if(_loc4_.length > 0)
            {
               outputText("<b><u>" + param1.toUpperCase() + "</u></b>\n");
            }
            for each(_loc6_ in _loc4_)
            {
               outputText("<u><a href=\"event:" + _loc6_.@name + "\">" + _loc6_.@name + "</a></u>\n");
            }
         };
         linkhandler = function(param1:TextEvent):void
         {
            var _loc2_:Function = null;
            mainView.mainText.removeEventListener(TextEvent.LINK,linkhandler);
            if(param1.text == "-1")
            {
               mainView.mainText.removeEventListener(TextEvent.LINK,linkhandler);
               if(selectedScene != SceneLib)
               {
                  testScene();
               }
               else
               {
                  accessDebugMenu();
               }
               return;
            }
            if(selectedScene[param1.text] is Function)
            {
               clearOutput();
               doNext(accessDebugMenu);
               _loc2_ = selectedScene[param1.text];
               selectedScene = null;
               _loc2_();
            }
            else
            {
               selectedScene = selectedScene[param1.text];
               testScene(selectedScene);
            }
         };
         clearOutput();
         if(!selected)
         {
            selected = SceneLib;
         }
         this.selectedScene = selected;
         mainView.mainText.addEventListener(TextEvent.LINK,linkhandler);
         getFun("variable",selected);
         getFun("method",selected);
         menu();
         addButton(0,"Back",linkhandler,new TextEvent(TextEvent.LINK,false,false,"-1"));
      }
      
      private function zenniDebugMenu() : void
      {
         clearOutput();
         outputText("<b>Perfected Chimera Tests</b>\n\n" + "Test Zenni encounters, sample progression, laboratory, Hollow Star, and combat.\n\n" + "Current state: met=" + flags[kFLAGS.ZENNI_MET] + ", samples=" + int(flags[kFLAGS.ZENNI_SAMPLE_DRAGON] > 0) + "/" + int(flags[kFLAGS.ZENNI_SAMPLE_SPHINX] > 0) + "/" + int(flags[kFLAGS.ZENNI_SAMPLE_SIREN] > 0) + "/" + int(flags[kFLAGS.ZENNI_SAMPLE_MANTICORE] > 0) + ", Ember blood history=" + flags[kFLAGS.ZENNI_EMBER_BLOOD_INGESTED] + ", Hollow Star found=" + flags[kFLAGS.ZENNI_HOLLOW_STAR_ENTERED] + ", pre-meeting destruction=" + flags[kFLAGS.ZENNI_PHYLACTERY_DESTROYED_PRE_MEETING] + ", transformed=" + flags[kFLAGS.ZENNI_INTEGRATION_COMPLETE] + ", betrayed=" + flags[kFLAGS.ZENNI_BETRAYED] + ".\n\n" + "Use the scene controls to inspect the laboratory, sanctuary, and combat behavior.");
         menu();
         addButton(0,"Meet Zenni",function():void
         {
            SceneLib.zenniScene.firstMeeting();
         });
         addButton(1,"Preset: Met / No Samples",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            zenniDebugMenu();
         });
         addButton(2,"Preset: 1 Sample",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            zenniDebugMenu();
         });
         addButton(3,"Preset: 2 Samples",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SPHINX] = 1;
            zenniDebugMenu();
         });
         addButton(4,"Preset: 3 Samples",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SPHINX] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SIREN] = 1;
            zenniDebugMenu();
         });
         addButton(5,"Preset: 4 Samples",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SPHINX] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SIREN] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_MANTICORE] = 1;
            zenniDebugMenu();
         });
         addButton(6,"Preset: Destroyed Before Meeting",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_PHYLACTERY_DESTROYED_PRE_MEETING] = 1;
            zenniDebugMenu();
         });
         addButton(7,"Preset: Betrayal",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_BETRAYED] = 1;
            zenniDebugMenu();
         });
         addButton(9,"Enter Laboratory",function():void
         {
            SceneLib.zenniScene.enterLab();
         });
         addButton(10,"Hollow Star",function():void
         {
            SceneLib.zenniScene.discoverHollowStar();
         });
         addButton(11,"Phoenix Rebirth",this.zenniRebirthTests).hint("Test lethal boss recovery, nonlethal sparring, or prepare a low-HP follower.");
         addButton(12,"Composite Weapons",this.zenniWeaponsMenu);
         addButton(13,"More Tests",this.zenniDebugMore);
         addButton(8,"Reset Zenni Flags",function():void
         {
            resetZenniFlags();
            zenniDebugMenu();
         }).hint("Clears all Zenni-related flags.");
         addButton(14,"Back",this.accessDebugMenu);
      }
      
      private function zenniDebugMore() : void
      {
         clearOutput();
         outputText("<b>Perfected Chimera — Scenario Tests</b>\n\nSet up a focused scenario without changing unrelated save data. Use the state diagnostic to check logical preconditions. Combat and scene presentation still require in-game inspection.\n\n");
         menu();
         addButton(0,"Fresh State",function():void
         {
            resetZenniFlags();
            zenniDebugMore();
         });
         addButton(1,"Ember Blood",function():void
         {
            flags[kFLAGS.ZENNI_EMBER_BLOOD_INGESTED] = 1;
            zenniDebugMore();
         });
         addButton(2,"Met/Research",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            zenniDebugMore();
         });
         addButton(3,"Supplier",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            flags[kFLAGS.ZENNI_SHOP_STAGE] = 1;
            zenniDebugMore();
         });
         addButton(4,"Perfected Form",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SPHINX] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SIREN] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_MANTICORE] = 1;
            flags[kFLAGS.ZENNI_INTEGRATION_COMPLETE] = 1;
            flags[kFLAGS.ZENNI_SHOP_STAGE] = 2;
            zenniDebugMore();
         });
         addButton(5,"Trial Passed",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SPHINX] = 1;
            flags[kFLAGS.ZENNI_FOLLOWER] = 1;
            flags[kFLAGS.ZENNI_RECRUIT_TRIAL_WON] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SIREN] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_MANTICORE] = 1;
            flags[kFLAGS.ZENNI_INTEGRATION_COMPLETE] = 1;
            SceneLib.zenniScene.campVisit();
         }).hint("Open Zenni at camp. Travel together no longer requires a follower slot or Leadership perk.");
         addButton(6,"Hollow Star",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_HOLLOW_STAR_ENTERED] = 1;
            zenniDebugMore();
         });
         addButton(7,"Early Break",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_PHYLACTERY_DESTROYED_PRE_MEETING] = 1;
            zenniDebugMore();
         });
         addButton(8,"Vault Revealed",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SPHINX] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SIREN] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_MANTICORE] = 1;
            flags[kFLAGS.ZENNI_PHYLACTERY_REVEALED] = 1;
            zenniDebugMore();
         });
         addButton(9,"Betrayed",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_BETRAYED] = 1;
            zenniDebugMore();
         });
         addButton(10,"State Check",this.zenniStateCheck);
         addButton(11,"Laboratory",function():void
         {
            SceneLib.zenniScene.enterLab();
         });
         addButton(12,"Sanctuary",function():void
         {
            SceneLib.zenniScene.discoverHollowStar();
         });
         CONFIG::release
         {
            addButton(13,"Weapons",this.zenniWeaponsMenu);
         }
         CONFIG::debug
         {
            addButton(13,"Route Presets",this.familyCampaignDebugMenu).hint("Set up a Cliffs campaign checkpoint, captive study, or companion roster.");
         }
         addButton(14,"Back",this.zenniDebugMenu);
      }

      CONFIG::debug
      {
         private function familyCampaignDebugMenu() : void
         {
            clearOutput();
            outputText("<b>Cliffs Campaign Debug Presets</b>\n\nEach preset resets Zenni's state and sets the Champion's gems and corruption. The study preset also stocks healing herbs if there is room in the inventory.\n\n");
            menu();
            addButton(0,"Post-trial: 20",this.familyCampaignPreset,0,20).hint("Start at the highest corruption allowed on the good route.");
            addButton(1,"Post-trial: 80",this.familyCampaignPreset,0,80).hint("Start at the lowest corruption allowed on the corruption route.");
            addButton(2,"Act II: Good",this.familyCampaignPreset,2,20);
            addButton(3,"Act III: Corrupt",this.familyCampaignPreset,3,80);
            addButton(4,"Captive Study",this.familyCampaignPreset,4,80,ZenniScene.CALIBRATION_GEM_COST * 2).hint("Start with Vey and the thief held and two sessions already recorded.");
            addButton(5,"Field Roster",this.familyCampaignPreset,5,20);
            addButton(6,"Post-trial: 21",this.familyCampaignPreset,0,21).hint("Check the first value above the good route threshold.");
            addButton(7,"Post-trial: 79",this.familyCampaignPreset,0,79).hint("Check the last value below the corruption route threshold.");
            addButton(8,"Act III: Good",this.familyCampaignPreset,3,20);
            addButton(9,"Short on Gems",this.familyCampaignPreset,3,20,ZenniScene.SAFE_TRANSFER_GEM_COST - 1).hint("Start after the good route's enforcer fight one gem short of the transfer fee.");
            addButton(10,"Act II: Corrupt",this.familyCampaignPreset,2,80);
            addButton(13,"Weapons",this.zenniWeaponsMenu);
            addButton(14,"Back",this.zenniDebugMore);
         }

         private function familyCampaignPreset(checkpoint:int, corruption:int, gems:int = 500) : void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SPHINX] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SIREN] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_MANTICORE] = 1;
            flags[kFLAGS.ZENNI_INTEGRATION_COMPLETE] = 1;
            flags[kFLAGS.ZENNI_RECRUIT_TRIAL_WON] = 1;
            flags[kFLAGS.ZENNI_FOLLOWER] = 1;
            flags[kFLAGS.ZENNI_TRAVELING] = 1;
            flags[kFLAGS.ZENNI_FAMILY_ACTIVE] = 1;
            player.gems = gems;
            player.cor = corruption;

            if(checkpoint >= 2)
            {
               flags[kFLAGS.ZENNI_FAMILY_ROUTE] = corruption >= 80 ? 2 : 1;
               flags[kFLAGS.ZENNI_FAMILY_ACT] = Math.min(checkpoint,4);
            }
            if(checkpoint >= 3)
            {
               flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES] = corruption <= 20 && gems == ZenniScene.SAFE_TRANSFER_GEM_COST - 1 ? 31 : 15;
            }
            if(checkpoint >= 4)
            {
               flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] = 1;
               flags[kFLAGS.ZENNI_DAUGHTER_RECRUITED_MASK] = 15;
            }
            if(checkpoint == 4)
            {
               flags[kFLAGS.ZENNI_THIEF_HELD] = 1;
               flags[kFLAGS.ZENNI_STUDY_COUNT] = 2;
               var herbShortfall:int = 2 - player.itemCount(consumables.HEALHERB);
               if(herbShortfall > 0)
               {
                  inventory.tryAddMultipleItemsToPlayer(consumables.HEALHERB,herbShortfall);
               }
            }
            SceneLib.zenniScene.initializePartyBody();
            SceneLib.zenniScene.firstMeeting();
         }
      }

      private function zenniStateCheck() : void
      {
         clearOutput();
         var _loc1_:int = 0;
         if(flags[kFLAGS.ZENNI_SAMPLE_DRAGON] > 0)
         {
            _loc1_++;
         }
         if(flags[kFLAGS.ZENNI_SAMPLE_SPHINX] > 0)
         {
            _loc1_++;
         }
         if(flags[kFLAGS.ZENNI_SAMPLE_SIREN] > 0)
         {
            _loc1_++;
         }
         if(flags[kFLAGS.ZENNI_SAMPLE_MANTICORE] > 0)
         {
            _loc1_++;
         }
         outputText("<b>Zenni Scenario Validation</b>\n\n");
         outputText("Samples: " + _loc1_ + "/4\n");
         outputText("Appearance state: " + (SceneLib.zenniScene.isPerfected() ? "Perfected" : "Prototype") + (_loc1_ == 4 && !SceneLib.zenniScene.isPerfected() ? " (integration ready)" : "") + "\n");
         outputText("Integration completed: " + flags[kFLAGS.ZENNI_INTEGRATION_COMPLETE] + "\n");
         outputText("<b>" + (flags[kFLAGS.ZENNI_BETRAYED] > 0 && flags[kFLAGS.ZENNI_FOLLOWER] > 0 ? "FAIL" : "PASS") + "</b> A hostile Zenni cannot remain recruited.\n");
         outputText("<b>" + (flags[kFLAGS.ZENNI_BETRAYED] > 0 && SceneLib.zenniScene.isTraveling() ? "FAIL" : "PASS") + "</b> A hostile Zenni cannot accompany you.\n");
         outputText("<b>" + (flags[kFLAGS.ZENNI_PHYLACTERY_DESTROYED_PRE_MEETING] > 0 && flags[kFLAGS.ZENNI_BETRAYED] > 0 && flags[kFLAGS.ZENNI_MET] == 0 ? "FAIL" : "PASS") + "</b> Early phylactery destruction does not trigger retroactive hostility.\n");
         outputText("<b>" + (flags[kFLAGS.ZENNI_DRAGON_SPECIAL] > 0 && flags[kFLAGS.ZENNI_EMBER_BLOOD_INGESTED] == 0 ? "FAIL" : "PASS") + "</b> Ember-specific upgrade requires actual blood history.\n");
         outputText("<b>" + (flags[kFLAGS.ZENNI_PHYLACTERY_REVEALED] > 0 && _loc1_ != 4 ? "FAIL" : "PASS") + "</b> Phylactery mechanics revealed only at final research milestone.\n");
         outputText("Combat execution, automatic healing, player save/reload, sprite display and menu navigation: UNTESTED by this logical check.\n\n");
         menu();
         addButton(0,"Back",this.zenniDebugMore);
      }
      
      private function zenniRebirthTests() : void
      {
         clearOutput();
         outputText("<b>Zenni — Phoenix Rebirth Tests</b>\n\nEach preset resets Zenni-only flags and changes her relationship state. Save first. Boss rebirth occurs during a hostile lethal encounter or the separate perfected-form recruitment duel; ordinary sparring must not trigger it. Follower presets leave Zenni at one HP. Enemy actions normally choose the Champion or Zenni at random, with all hits in one action staying on the same target. Hollow Star area attacks hit both. Test her independent HP, once-per-fight rebirth, and camp reconstruction.\n\n");
         menu();
         addButton(0,"Nonlethal Spar",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            SceneLib.zenniScene.startDebugCombat();
         });
         addButton(1,"Hostile Proto",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_BETRAYED] = 1;
            SceneLib.zenniScene.startDebugCombat();
         });
         addButton(2,"Hostile Perfect",function():void
         {
            resetZenniFlags();
            flags[kFLAGS.ZENNI_MET] = 1;
            flags[kFLAGS.ZENNI_BETRAYED] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SPHINX] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SIREN] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_MANTICORE] = 1;
            flags[kFLAGS.ZENNI_INTEGRATION_COMPLETE] = 1;
            SceneLib.zenniScene.startDebugCombat();
         });
         addButton(3,"Follower Trial",function():void
         {
            zenniLowHPFollowerPreset(false);
         });
         addButton(4,"Follower Ready",function():void
         {
            zenniLowHPFollowerPreset(true);
         });
         addButton(14,"Back",this.zenniDebugMenu);
      }
      
      private function zenniLowHPFollowerPreset(param1:Boolean) : void
      {
         this.resetZenniFlags();
         flags[kFLAGS.ZENNI_MET] = 1;
         flags[kFLAGS.ZENNI_FOLLOWER] = 1;
         flags[kFLAGS.ZENNI_TRAVELING] = 1;
         flags[kFLAGS.ZENNI_RECRUIT_TRIAL_WON] = 1;
         flags[kFLAGS.ZENNI_PARTY_INITIALIZED] = 1;
         flags[kFLAGS.ZENNI_PARTY_HP] = 1;
         flags[kFLAGS.ZENNI_PARTY_GUARD] = 0;
         if(param1)
         {
            flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SPHINX] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_SIREN] = 1;
            flags[kFLAGS.ZENNI_SAMPLE_MANTICORE] = 1;
            flags[kFLAGS.ZENNI_INTEGRATION_COMPLETE] = 1;
         }
         flags[kFLAGS.ZENNI_PARTY_LAST_MAX] = SceneLib.zenniScene.partyMaxHP();
         clearOutput();
         outputText("Zenni is traveling at one HP. Single-target enemy actions choose randomly between you and her; Hollow Star area attacks hit you both. A lethal hit triggers her first Phoenix Rebirth. After the next lethal hit she returns to camp, where you must ask her to rejoin.\n\n");
         menu();
         addButton(0,"Back",this.zenniDebugMenu);
      }
      
      private function zenniWeaponsMenu() : void
      {
         clearOutput();
         outputText("<b>Composite Weapons — Zenni Tests</b>\n\nChoose a combined technique or one individual eye. Zenni will use it on her first turn; subsequent turns follow her normal combat choices. Save before testing.\n\n");
         menu();
         addButton(0,"Fourfold Pounce",function():void
         {
            zenniForcedAttack(1);
         });
         addButton(1,"Stinger Sweep",function():void
         {
            zenniForcedAttack(2);
         });
         addButton(2,"Breathstorm",function():void
         {
            zenniForcedAttack(3);
         });
         addButton(3,"Resonant Voice",function():void
         {
            zenniForcedAttack(4);
         });
         addButton(4,"Petrifying Eyes",function():void
         {
            zenniForcedAttack(5);
         });
         addButton(5,"Adaptation",function():void
         {
            zenniForcedAttack(6);
         });
         addButton(6,"Gold Eye",function():void
         {
            zenniForcedAttack(7);
         });
         addButton(7,"Green Eye",function():void
         {
            zenniForcedAttack(8);
         });
         addButton(8,"Violet Eye",function():void
         {
            zenniForcedAttack(9);
         });
         addButton(9,"Red Eye",function():void
         {
            zenniForcedAttack(10);
         });
         addButton(10,"Blue Eye",function():void
         {
            zenniForcedAttack(11);
         });
         addButton(11,"Pink Eye",function():void
         {
            zenniForcedAttack(12);
         });
         addButton(12,"Synthesis",function():void
         {
            zenniForcedAttack(13);
         });
         if(SceneLib.zenniScene.isPerfected())
         {
            addButton(13,"Pandora\'s Genesis",function():void
            {
               zenniForcedAttack(14);
            });
         }
         addButton(14,"Back",this.zenniDebugMenu);
      }
      
      private function zenniForcedAttack(param1:int) : void
      {
         flags[kFLAGS.ZENNI_DEBUG_FORCED_MOVE] = param1;
         SceneLib.zenniScene.startDebugCombat();
      }
      
      private function resetZenniFlags() : void
      {
         SceneLib.zenniScene.removeFromTeam();
         flags[kFLAGS.ZENNI_MET] = 0;
         flags[kFLAGS.ZENNI_SAMPLE_DRAGON] = 0;
         flags[kFLAGS.ZENNI_SAMPLE_SPHINX] = 0;
         flags[kFLAGS.ZENNI_SAMPLE_SIREN] = 0;
         flags[kFLAGS.ZENNI_SAMPLE_MANTICORE] = 0;
         flags[kFLAGS.ZENNI_EMBER_BLOOD_INGESTED] = 0;
         flags[kFLAGS.ZENNI_PHYLACTERY_DESTROYED_PRE_MEETING] = 0;
         flags[kFLAGS.ZENNI_BETRAYED] = 0;
         flags[kFLAGS.ZENNI_HOLLOW_STAR_ENTERED] = 0;
         flags[kFLAGS.ZENNI_LAB_UNLOCKED] = 0;
         flags[kFLAGS.ZENNI_PHYLACTERY_REVEALED] = 0;
         flags[kFLAGS.ZENNI_FOLLOWER] = 0;
         flags[kFLAGS.ZENNI_RECRUIT_TRIAL_WON] = 0;
         flags[kFLAGS.ZENNI_SHOP_STAGE] = 0;
         flags[kFLAGS.ZENNI_INTEGRATION_COMPLETE] = 0;
         flags[kFLAGS.ZENNI_DRAGON_SPECIAL] = 0;
         flags[kFLAGS.ZENNI_DEBUG_FORCED_MOVE] = 0;
         flags[kFLAGS.ZENNI_RESEARCH_APPROACH] = 0;
         flags[kFLAGS.ZENNI_LAB_ARCHIVES] = 0;
         flags[kFLAGS.ZENNI_LAB_GROWTH_AUDIT] = 0;
         flags[kFLAGS.ZENNI_LAB_CONTAINMENT] = 0;
         flags[kFLAGS.ZENNI_LAB_RESONANCE] = 0;
         flags[kFLAGS.ZENNI_LAB_WORKSHOP] = 0;
         flags[kFLAGS.ZENNI_LAB_PRESSURE] = 0;
         flags[kFLAGS.ZENNI_LAB_ARCHIVE_GIFT] = 0;
         flags[kFLAGS.ZENNI_LAB_WORKSHOP_GIFT] = 0;
         flags[kFLAGS.ZENNI_TALK_SELF] = 0;
         flags[kFLAGS.ZENNI_TALK_ETHICS] = 0;
         flags[kFLAGS.ZENNI_TALK_PURPOSE] = 0;
         flags[kFLAGS.ZENNI_TALK_EXPERIMENTS] = 0;
         flags[kFLAGS.ZENNI_TALK_EYES] = 0;
         flags[kFLAGS.ZENNI_TALK_SURVIVAL] = 0;
         flags[kFLAGS.ZENNI_TALK_LAB] = 0;
         flags[kFLAGS.ZENNI_TALK_PLAYER] = 0;
         flags[kFLAGS.ZENNI_TALK_TRUST] = 0;
         flags[kFLAGS.ZENNI_TALK_STORY] = 0;
         flags[kFLAGS.ZENNI_TALK_FIELD] = 0;
         flags[kFLAGS.ZENNI_TALK_LINEAGES] = 0;
         flags[kFLAGS.ZENNI_PARTY_INITIALIZED] = 0;
         flags[kFLAGS.ZENNI_PARTY_HP] = 0;
         flags[kFLAGS.ZENNI_PARTY_GUARD] = 0;
         flags[kFLAGS.ZENNI_TRAVELING] = 0;
         flags[kFLAGS.ZENNI_TURN_ACTED] = 0;
         flags[kFLAGS.ZENNI_PARTY_PANDORA_USED] = 0;
         flags[kFLAGS.ZENNI_PARTY_REBIRTH_USED] = 0;
         flags[kFLAGS.ZENNI_TALK_FAMILY] = 0;
         flags[kFLAGS.ZENNI_DAUGHTER_SERAPHINE] = 0;
         flags[kFLAGS.ZENNI_DAUGHTER_VESPERA] = 0;
         flags[kFLAGS.ZENNI_DAUGHTER_CINDRA] = 0;
         flags[kFLAGS.ZENNI_DAUGHTER_FROSTWHISPER] = 0;
         flags[kFLAGS.ZENNI_SLEEP_AMBUSH_DONE] = 0;
         flags[kFLAGS.ZENNI_LAB_CONFRONTATIONS] = 0;
         flags[kFLAGS.ZENNI_STAR_ENCOUNTERS] = 0;
         flags[kFLAGS.ZENNI_STAR_TRAPS_DISABLED] = 0;
         flags[kFLAGS.ZENNI_STAR_WARDEN] = 0;
         flags[kFLAGS.ZENNI_STAR_REWARD] = 0;
         flags[kFLAGS.ZENNI_STAR_ATTUNED] = 0;
         flags[kFLAGS.ZENNI_FAMILY_REFLECTION] = 0;
         flags[kFLAGS.ZENNI_LAST_PROJECT_DAY] = 0;
         flags[kFLAGS.ZENNI_PROJECT_COUNT] = 0;
         flags[kFLAGS.ZENNI_STAR_DEBRIEF] = 0;
         flags[kFLAGS.ZENNI_PARTY_LAST_MAX] = 0;
         flags[kFLAGS.ZENNI_LAST_TREATMENT_DAY] = 0;
         flags[kFLAGS.ZENNI_FAMILY_ROUTE] = 0;
         flags[kFLAGS.ZENNI_FAMILY_ACT] = 0;
         flags[kFLAGS.ZENNI_FAMILY_OBJECTIVES] = 0;
         flags[kFLAGS.ZENNI_FAMILY_ACTIVE] = 0;
         flags[kFLAGS.ZENNI_DAUGHTER_RECRUITED_MASK] = 0;
         flags[kFLAGS.ZENNI_SERAPHINE_HP] = 0;
         flags[kFLAGS.ZENNI_VESPERA_HP] = 0;
         flags[kFLAGS.ZENNI_CINDRA_HP] = 0;
         flags[kFLAGS.ZENNI_FROSTWHISPER_HP] = 0;
         flags[kFLAGS.ZENNI_DAUGHTER_HP_INIT_MASK] = 0;
         flags[kFLAGS.ZENNI_THIEF_HELD] = 0;
         flags[kFLAGS.ZENNI_STUDY_COUNT] = 0;
         flags[kFLAGS.ZENNI_LAST_STUDY_DAY] = 0;
         flags[kFLAGS.ZENNI_SUBJECT_SYNTHESIS] = 0;
         flags[kFLAGS.ZENNI_FAMILY_CAMPAIGN_COMPLETE] = 0;
      }
      
      private function testTfMenu() : void
      {
         var list:Array;
         var key:String = null;
         var linkhandler:Function = null;
         var tf:PossibleEffect = null;
         linkhandler = function(param1:TextEvent):void
         {
            var _loc3_:String = null;
            mainView.mainText.removeEventListener(TextEvent.LINK,linkhandler);
            var _loc2_:PossibleEffect = param1.text in transformations ? transformations[param1.text] as PossibleEffect : null;
            if(param1.text == "-1" || !_loc2_)
            {
               accessDebugMenu();
            }
            else
            {
               CoC.instance.currentText = "";
               _loc2_.applyEffect();
               _loc3_ = CoC.instance.currentText;
               mainViewManager.updateCharviewIfNeeded();
               testTfMenu();
               rawOutputText(_loc3_);
               flushOutputTextToGUI();
            }
         };
         clearOutput();
         mainView.mainText.addEventListener(TextEvent.LINK,linkhandler);
         outputText("<b>Test transformations:</b>\n");
         list = keys(transformations,true).sort();
         for each(key in list)
         {
            tf = transformations[key] as PossibleEffect;
            if(tf)
            {
               outputText("\n");
               if(tf.isPossible())
               {
                  outputText("<u>");
               }
               outputText("<a href=\"event:" + key + "\">" + key + "</a>");
               if(tf.isPossible())
               {
                  outputText("</u>");
               }
               outputText(" / " + tf.name);
               if(tf is Transformation && (tf as Transformation).isPresent())
               {
                  outputText(" [font-green]present[/font]");
               }
               else if(!tf.isPossible())
               {
                  outputText(" [font-red]impossible[/font]");
               }
            }
         }
         outputText("\n\n");
         menu();
         addButton(0,"Back",linkhandler,new TextEvent(TextEvent.LINK,false,false,"-1"));
      }
      
      private function itemSpawnMenu() : void
      {
         this.setItemArrays();
         clearOutput();
         outputText("Select a category.");
         menu();
         addButton(0,"Transformatives",this.displayItemList,this.transformativeArray);
         addButton(1,"Consumables",this.displayItemList,this.consumableArray);
         addButton(2,"Dyes",this.displayItemList,this.dyeArray);
         addButton(3,"Materials",this.displayItemList,this.materialArray);
         addButton(4,"Rare Items",this.displayItemList,this.rareArray);
         addButton(5,"Weapons",this.displayItemList,this.weaponArray);
         addButton(6,"Shields",this.displayItemList,this.shieldArray);
         addButton(7,"Armours",this.displayItemList,this.armourArray);
         addButton(8,"Undergarments",this.displayItemList,this.undergarmentArray);
         addButton(9,"Accessories",this.displayItemList,this.accessoryArray);
         addButton(10,"ConsumableLib",this.displayItemList,this.testArray);
         addButton(12,"Dynamic",this.dynamicItemMenu);
         addButton(13,"Enchanted",this.enchantedItemMenu);
         addButton(14,"Back",this.accessDebugMenu);
      }
      
      private function dynamicItemMenu() : void
      {
         this.hideItemParams();
         clearOutput();
         menu();
         var _loc1_:ButtonDataList = new ButtonDataList();
         _loc1_.add("HairDye",curry(this.configureTemplate,itemTemplates.THairDye));
         submenu(_loc1_,this.itemSpawnMenu);
      }
      
      private function hideItemParams() : void
      {
         if(this.itemParamsBlock)
         {
            mainView.removeElement(this.itemParamsBlock);
            this.itemParamsBlock = null;
         }
      }
      
      private function configureTemplate(param1:ItemTemplate, param2:Array = null) : void
      {
         var parameters:Object = null;
         var def:Object = null;
         var row:Block = null;
         var element:DisplayObject = null;
         var template:ItemTemplate = param1;
         var paramsDef:Array = param2;
         paramsDef ||= template.metadata.params;
         clearOutput();
         outputText(template.name + " parameters:\n");
         flushOutputTextToGUI();
         parameters = {};
         this.itemParamsBlock = new Block({
            "layoutConfig":{
               "type":"flow",
               "direction":"column",
               "gap":2
            },
            "x":mainView.mainText.x,
            "y":mainView.mainText.y + 24,
            "width":mainView.mainText.width,
            "height":mainView.mainText.height - 24
         });
         mainView.hotkeysDisabled = true;
         mainView.addElement(this.itemParamsBlock);
         for each(def in paramsDef)
         {
            parameters[def.name] = def.value;
            row = new Block({"height":24});
            row.addTextField({"text":def.label || def.name});
            switch(def.type)
            {
               case "text":
                  element = (function(param1:Object):DisplayObject
                  {
                     return row.addTextInput({"bindText":[parameters,param1.name]});
                  })(def);
                  break;
               case "number":
                  element = (function(param1:Object):DisplayObject
                  {
                     return row.addTextInput({"bindNumber":[parameters,param1.name]});
                  })(def);
                  break;
               default:
                  element = row.addTextField({"text":"Bad type " + def.type});
            }
            if(element)
            {
               element.x = this.itemParamsBlock.width * 1 / 5;
               element.width = this.itemParamsBlock.width * 4 / 5;
               element.visible = true;
               row.addElement(element);
               this.itemParamsBlock.addElement(row);
            }
         }
         menu();
         addButton(0,"Create",this.createDynamicItem,template,parameters);
         addButton(14,"Back",this.dynamicItemMenu);
      }
      
      private function createDynamicItem(param1:ItemTemplate, param2:Object) : void
      {
         clearOutput();
         this.hideItemParams();
         inventory.takeItem(param1.createItem(param2),this.dynamicItemMenu);
      }
      
      private function enchantedItemMenu() : void
      {
         var paramGrid:Block;
         var typesAndSubtypes:Array;
         var params:Object = null;
         var k:String = null;
         var effectGrid:Block = null;
         var i:int = 0;
         clearOutput();
         outputText("Create an enchanted item");
         flushOutputTextToGUI();
         params = {
            "typeSubtype":"weapon/sword",
            "rarity":ItemConstants.RARITY_COMMON,
            "curse":ItemConstants.CS_HIDDEN_UNCURSED,
            "quality":0,
            "effects":[{
               "identified":true,
               "type":0,
               "params":"0"
            },{
               "identified":true,
               "type":0,
               "params":"0"
            },{
               "identified":true,
               "type":0,
               "params":"0"
            },{
               "identified":true,
               "type":0,
               "params":"0"
            }]
         };
         this.hideItemParams();
         this.itemParamsBlock = new Block({
            "layoutConfig":{
               "type":"flow",
               "direction":"column",
               "gap":2,
               "stretch":true
            },
            "x":mainView.mainText.x,
            "y":mainView.mainText.y + 24,
            "width":mainView.mainText.width,
            "height":mainView.mainText.height - 24
         });
         paramGrid = new Block({"layoutConfig":{
            "type":"grid",
            "columns":[1 / 3,2 / 3],
            "gap":2,
            "setWidth":true
         }});
         typesAndSubtypes = [];
         for each(k in keys(DynamicWeapon.Subtypes).sort())
         {
            typesAndSubtypes.push("weapon/" + k);
         }
         for each(k in keys(DynamicArmor.Subtypes).sort())
         {
            typesAndSubtypes.push("armor/" + k);
         }
         paramGrid.addTextField("Type/Subtype");
         paramGrid.addComboBox({
            "bindValue":[params,"typeSubtype"],
            "items":typesAndSubtypes
         });
         paramGrid.addTextField("Rarity");
         paramGrid.addComboBox({
            "bindValue":[params,"rarity"],
            "items":ItemConstants.Rarities,
            "labelKey":"name",
            "valueKey":"value"
         });
         paramGrid.addTextField("Curse status");
         paramGrid.addComboBox({
            "bindValue":[params,"curse"],
            "items":[{
               "label":"Unknown uncursed",
               "data":ItemConstants.CS_HIDDEN_UNCURSED
            },{
               "label":"Known uncursed",
               "data":ItemConstants.CS_KNOWN_UNCURSED
            },{
               "label":"Unknown cursed",
               "data":ItemConstants.CS_HIDDEN_CURSED
            },{
               "label":"Known cursed",
               "data":ItemConstants.CS_KNOWN_CURSED
            }]
         });
         paramGrid.addTextField("Quality");
         paramGrid.addTextInput({"bindNumber":[params,"quality"]});
         this.itemParamsBlock.addElement(paramGrid);
         effectGrid = new Block({"layoutConfig":{
            "type":"grid",
            "columns":[1 / 3,1 / 3,1 / 3],
            "gap":2,
            "setWidth":true
         }});
         effectGrid.addTextField("Identified");
         effectGrid.addTextField("Enchantment type");
         effectGrid.addTextField("Enchantment power/params");
         i = 0;
         while(i < params.effects.length)
         {
            effectGrid.addComboBox({
               "bindValue":[params.effects[i],"identified"],
               "items":[{
                  "label":"identified",
                  "data":true
               },{
                  "label":"unidentified",
                  "data":false
               }]
            },{"setWidth":false});
            effectGrid.addComboBox({
               "items":[{
                  "name":"(none)",
                  "id":0
               }].concat(values(EnchantmentType.ENCHANTMENT_TYPES)),
               "labelKey":"name",
               "valueKey":"id",
               "bindValue":[params.effects[i],"type"]
            });
            effectGrid.addTextInput({"bindText":[params.effects[i],"params"]});
            i++;
         }
         this.itemParamsBlock.addElement(effectGrid);
         mainView.hotkeysDisabled = true;
         mainView.addElement(this.itemParamsBlock);
         menu();
         addButton(0,"Spawn",function():void
         {
            var _loc2_:Object = null;
            var _loc3_:Object = null;
            var _loc4_:ItemType = null;
            hideItemParams();
            clearOutput();
            rawOutputText(JSON.stringify(params));
            outputText("\n\n");
            var _loc1_:Array = [];
            for each(_loc2_ in params.effects)
            {
               if(_loc2_.type)
               {
                  _loc1_.push([_loc2_.identified ? 1 : 0,_loc2_.type].concat(JSON.parse("[" + _loc2_.params + "]")));
               }
            }
            _loc3_ = {
               "t":params.typeSubtype.split("/")[1],
               "r":params.rarity,
               "q":params.quality,
               "c":params.curse,
               "e":_loc1_
            };
            rawOutputText(JSON.stringify(_loc3_));
            outputText("\n\n");
            switch(params.typeSubtype.split("/")[0])
            {
               case "weapon":
                  _loc4_ = itemTemplates.TDynamicWeapon.createItem(_loc3_);
                  break;
               case "armor":
                  _loc4_ = itemTemplates.TDynamicArmor.createItem(_loc3_);
                  break;
               default:
                  throw new Error(params.typeSubtype);
            }
            outputText(_loc4_.shortName + "\n" + _loc4_.longName + "\n" + _loc4_.description);
            doNext(inventory.takeItem,_loc4_,itemSpawnMenu);
         });
         addButton(5,"Random",function():void
         {
            hideItemParams();
            clearOutput();
            var _loc1_:ItemType = DynamicItems.randomItem({"identified":true});
            inventory.takeItem(_loc1_,enchantedItemMenu);
         });
         addButton(6,"Random x20",this.generate20RandomItems);
         addButton(14,"Back",function():void
         {
            hideItemParams();
            itemSpawnMenu();
         });
      }
      
      private function generate20RandomItems() : void
      {
         var i:int;
         var item:ItemType = null;
         this.hideItemParams();
         clearOutput();
         mainView.linkHandler = function(param1:String):void
         {
            inventory.takeItem(ItemType.lookupItem(param1),enchantedItemMenu);
         };
         outputText("Click to take:");
         i = 0;
         while(i < 20)
         {
            item = DynamicItems.randomItem({"identified":true});
            outputText("\n" + mkLink(item.longName,item.id));
            i++;
         }
         menu();
         addButton(0,"Again",this.generate20RandomItems);
         addButton(14,"Back",this.itemSpawnMenu);
      }
      
      private function displayItemList(param1:Array) : void
      {
         var _loc4_:ItemSlotClass = null;
         var _loc5_:ItemType = null;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = new ItemSlotClass();
            _loc5_ = param1[_loc3_];
            if(_loc5_)
            {
               _loc4_.setItemAndQty(_loc5_,_loc5_.stackSize);
            }
            _loc2_.push(_loc4_);
            _loc3_++;
         }
         inventory.transferMenu(_loc2_,0,_loc2_.length,this.itemSpawnMenu,"Spawn Item",null,true,false);
      }
      
      private function displayItemPage(param1:Array, param2:int) : void
      {
         var _loc5_:ItemType = null;
         clearOutput();
         outputText("What item would you like to spawn? ");
         menu();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < 12)
         {
            _loc5_ = param1[(param2 - 1) * 12 + _loc4_];
            if(_loc5_)
            {
               addButton(_loc3_,_loc5_.shortName,inventory.takeItem,_loc5_,curry(this.displayItemPage,param1,param2)).itemIcon(_loc5_);
            }
            if(++_loc3_ == 4 || _loc3_ == 9)
            {
               _loc3_++;
            }
            _loc4_++;
         }
         if(!this.isNextPageEmpty(param1,param2))
         {
            addButton(4,"Next",this.displayItemPage,param1,param2 + 1);
         }
         if(!this.isPreviousPageEmpty(param1,param2))
         {
            addButton(9,"Previous",this.displayItemPage,param1,param2 - 1);
         }
         addButton(14,"Back",this.itemSpawnMenu);
      }
      
      private function isPreviousPageEmpty(param1:Array, param2:int) : Boolean
      {
         var _loc3_:Boolean = true;
         var _loc4_:int = 0;
         while(_loc4_ < 12)
         {
            if(param1[(param2 - 2) * 12 + _loc4_] != undefined)
            {
               _loc3_ = false;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function isNextPageEmpty(param1:Array, param2:int) : Boolean
      {
         var _loc3_:Boolean = true;
         var _loc4_:int = 0;
         while(_loc4_ < 12)
         {
            if(param1[param2 * 12 + _loc4_] != undefined)
            {
               _loc3_ = false;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function setItemArrays() : void
      {
         var item:ItemType = null;
         var addItemsFromLib:Function = function(param1:Array, param2:Object, param3:Class):void
         {
            var _loc4_:* = undefined;
            for each(_loc4_ in values(param2,true))
            {
               if(_loc4_ is ItemType && !(_loc4_ as ItemType).isNothing && _loc4_ is param3)
               {
                  param1.push(_loc4_);
               }
            }
            param1.sortOn("shortName");
         };
         if(this.setArrays)
         {
            return;
         }
         addItemsFromLib(this.testArray,consumables,Consumable);
         this.materialArray.push(useables.GREENGL);
         this.materialArray.push(useables.B_CHITN);
         this.materialArray.push(useables.T_SSILK);
         this.materialArray.push(useables.D_SCALE);
         this.materialArray.push(useables.RED_GEL);
         this.materialArray.push(useables.EBONBLO);
         this.materialArray.push(useables.WT_BRAN);
         this.materialArray.push(useables.TBAPLAT);
         this.materialArray.push(useables.DBAPLAT);
         this.materialArray.push(useables.RPLASMA);
         this.materialArray.push(useables.IMPSKLL);
         this.materialArray.push(useables.DEMSKLL);
         this.materialArray.push(useables.FIMPSKL);
         this.materialArray.push(useables.FDEMSKL);
         this.materialArray.push(useables.E_ICHOR);
         this.materialArray.push(useables.D_E_ICHOR);
         this.materialArray.push(useables.BTSOLUTION);
         this.materialArray.push(useables.SRESIDUE);
         this.materialArray.push(useables.DARKSTI);
         this.materialArray.push(useables.SOULMETB);
         this.materialArray.push(useables.TIN_ORE);
         this.materialArray.push(useables.COP_ORE);
         this.materialArray.push(useables.IRONORE);
         this.materialArray.push(useables.BRONZEB);
         this.materialArray.push(useables.SKYMETA);
         this.materialArray.push(useables.MOONSTO);
         this.materialArray.push(useables.MITHRAL);
         this.materialArray.push(useables.ADAMANT);
         this.materialArray.push(useables.ORICHAL);
         this.materialArray.push(useables.S_INGOT);
         this.materialArray.push(useables.G_INGOT);
         this.materialArray.push(useables.AMEGEM);
         this.materialArray.push(useables.EMDGEM);
         this.materialArray.push(useables.RBYGEM);
         this.materialArray.push(useables.SAPPGEM);
         this.materialArray.push(useables.TPAZGEM);
         this.materialArray.push(useables.ELSHARD);
         this.materialArray.push(useables.LELSHARD);
         this.materialArray.push(useables.ELCRYST);
         this.materialArray.push(useables.LELCRYST);
         this.materialArray.push(useables.EL_CORE);
         this.materialArray.push(useables.CONDOM);
         this.rareArray.push(consumables.BIMBOLQ);
         this.rareArray.push(consumables.BROBREW);
         this.rareArray.push(consumables.HUMMUS2);
         this.rareArray.push(consumables.P_PEARL);
         this.rareArray.push(useables.DBGWAND);
         this.rareArray.push(useables.GLDSTAT);
         for each(item in this.testArray)
         {
            if(item is HairDye)
            {
               this.dyeArray.push(item);
            }
            else if(this.materialArray.indexOf(item) == -1 && this.rareArray.indexOf(item) == -1)
            {
               if(item.hasTag(ItemConstants.U_TF))
               {
                  this.transformativeArray.push(item);
               }
               else
               {
                  this.consumableArray.push(item);
               }
            }
         }
         addItemsFromLib(this.weaponArray,weapons,Weapon);
         addItemsFromLib(this.weaponArray,weaponsrange,WeaponRange);
         addItemsFromLib(this.weaponArray,weaponsflyingswords,FlyingSwords);
         addItemsFromLib(this.shieldArray,shields,Shield);
         addItemsFromLib(this.armourArray,armors,Armor);
         addItemsFromLib(this.undergarmentArray,undergarments,Undergarment);
         addItemsFromLib(this.accessoryArray,jewelries,Jewelry);
         addItemsFromLib(this.accessoryArray,headjewelries,HeadJewelry);
         addItemsFromLib(this.accessoryArray,miscjewelries,MiscJewelry);
         this.setArrays = true;
      }
      
      private function statChangeMenu() : void
      {
         clearOutput();
         outputText("Which attribute would you like to alter?");
         menu();
         addButton(0,"Strength",this.statChangeAttributeMenu,"str");
         addButton(1,"Toughness",this.statChangeAttributeMenu,"tou");
         addButton(2,"Speed",this.statChangeAttributeMenu,"spe");
         addButton(3,"Intelligence",this.statChangeAttributeMenu,"int");
         addButton(5,"Libido",this.statChangeAttributeMenu,"lib");
         addButton(6,"Sensitivity",this.statChangeAttributeMenu,"sen");
         addButton(7,"Corruption",this.statChangeAttributeMenu,"cor");
         addButton(14,"Back",this.accessDebugMenu);
      }
      
      private function statChangeAttributeMenu(param1:String = "") : void
      {
         clearOutput();
         outputText("Increment or decrement by how much?");
         addButton(0,"Add 1",this.statChangeApply,param1,1);
         addButton(1,"Add 5",this.statChangeApply,param1,5);
         addButton(2,"Add 10",this.statChangeApply,param1,10);
         addButton(3,"Add 25",this.statChangeApply,param1,25);
         addButton(4,"Add 50",this.statChangeApply,param1,50);
         addButton(5,"Subtract 1",this.statChangeApply,param1,-1);
         addButton(6,"Subtract 5",this.statChangeApply,param1,-5);
         addButton(7,"Subtract 10",this.statChangeApply,param1,-10);
         addButton(8,"Subtract 25",this.statChangeApply,param1,-25);
         addButton(9,"Subtract 50",this.statChangeApply,param1,-50);
         addButton(14,"Back",this.statChangeMenu);
      }
      
      private function statChangeApply(param1:String = "", param2:Number = 0) : void
      {
         dynStats(param1,param2);
         statScreenRefresh();
         this.statChangeAttributeMenu(param1);
      }
      
      private function styleHackMenu() : void
      {
         menu();
         clearOutput();
         outputText("TEST STUFFZ");
         addButton(0,"ASPLODE",this.styleHackMenu);
         addButton(1,"Scorpion Tail",this.changeScorpionTail);
         addButton(2,"Be Manticore",this.getManticoreKit).hint("Gain everything needed to become a Manticore-morph.");
         addButton(3,"Be Dragonne",this.getDragonneKit).hint("Gain everything needed to become a Dragonne-morph.");
         addButton(5,"Tooltips Ahoy",EngineCore.doNothing).hint("Ahoy! I\'m a tooltip! I will show up a lot in future updates!","Tooltip 2.0");
         addButton(6,"Lights Out",this.startLightsOut,this.testVictoryFunc,this.testFailureFunc,null,"Test the lights out puzzle, fresh off TiTS!");
         addButton(7,"Isabella Birth",SceneLib.isabellaFollowerScene.isabellaGivesBirth).hint("Test Isabella giving birth for debugging purposes.","Trigger Isabella Giving Birth");
         addButton(8,"BodyPartEditor",this.bodyPartEditorRoot,this.styleHackMenu).hint("Inspect and fine-tune the player body parts");
         addButton(9,"Color Picker",this.colorPickerRoot).hint("HSL picker for skin/hair color");
         addButton(14,"Back",this.accessDebugMenu);
      }
      
      private function generateTagDemos(... rest) : String
      {
         var tags:Array = rest;
         return tags.map(function(param1:String, param2:int, param3:Array):String
         {
            return "\\[" + param1 + "\\] = " + Parser.recursiveParser("[" + param1 + "]").replace(" "," ");
         }).join(",\t");
      }
      
      private function colorPickerRoot() : void
      {
         var c:String;
         var palette:Array;
         var maps:Object;
         var hsl:Object = null;
         var h:int = 0;
         var s:int = 0;
         var l:int = 0;
         var mapname:String = null;
         var m:Array = null;
         var map:Object = null;
         var suffix:String = null;
         var colorname:String = null;
         clearOutput();
         mainViewManager.showPlayerDoll(false);
         c = this.pickerMode == "skin" ? player.skin.base.color : player.hairColor;
         if(c.charAt(0) != "$")
         {
            this.oldColor = c;
            hsl = Color.toHsl(mainView.charView.lookupColorValue(this.pickerMode,c));
            c = "$hsl(" + int(hsl.h) + "," + int(hsl.s) + "," + int(hsl.l) + ")";
            if(this.pickerMode == "skin")
            {
               player.skin.base.color = c;
            }
            else if(this.pickerMode == "hair")
            {
               player.hairColor = c;
            }
            h = int(hsl.h);
            s = int(hsl.s);
            l = int(hsl.l);
         }
         else
         {
            m = c.match(/^\$hsl\((\d+),(\d+),(\d+)\)$/);
            if(!m)
            {
               this.styleHackMenu();
            }
            h = int(m[1]);
            s = int(m[2]);
            l = int(m[3]);
         }
         displayHeader("Color picker");
         outputText("\nCurrent color:");
         outputText("\n<b>H</b>ue:\t\t\t" + h + " / 360\t(0: red, 120: green, 240: blue)");
         outputText("\n<b>S</b>aturation:\t\t" + s + " / 100\t(0: greyscale, 100: bright color)");
         outputText("\n<b>L</b>uminosity:\t" + l + " / 100\t(0: black, 50: bright color, 100: white)");
         outputText("\n\nCurrent mode: <b>" + this.pickerMode + " color</b>.");
         palette = [];
         maps = mainView.charView.palette.lookupObjects;
         for(mapname in maps)
         {
            map = maps[mapname];
            suffix = mapname == "common" ? "" : " (" + mapname + ")";
            for(colorname in map)
            {
               hsl = Color.toHsl(Color.convertColor(map[colorname]));
               palette.push({
                  "label":colorname + suffix + " (" + int(hsl.h) + ", " + int(hsl.s) + ", " + int(hsl.l) + ")",
                  "data":{
                     "name":colorname,
                     "h":hsl.h,
                     "s":hsl.s,
                     "l":hsl.l
                  }
               });
            }
         }
         palette.sortOn("label");
         CoC.instance.showComboBox(palette,"Known colors",function(param1:Object):void
         {
            oldColor = param1.data.name;
            colorPickerSet(param1.data.h,param1.data.s,param1.data.l);
         });
         outputText("<b>Missing colors:</b>");
         outputText("\n<i>" + ["ashen","caramel","cerulean","chocolate","crimson","crystal","dusky","emerald","golden","indigo","metallic","midnight","peach","sable","sanguine","silky","silver","tan","tawny","turquoise","aphotic blue-black","ashen grayish-blue","creamy-white","crimson platinum","dark blue","dark gray","dark green","deep blue","deep red","ghostly pale","glacial white","golden blonde","grayish-blue","light blonde","light blue","light gray","light green","light grey","light purple","lime green","mediterranean-toned","metallic golden","metallic silver","midnight black","pale white","pale yellow","platinum blonde","platinum crimson","purplish-black","quartz white","reddish-orange","rough gray","sandy brown","shiny black","silver blonde","silver-white","snow white","yellowish-green"].join("</i>, <i>") + "</i>.");
         outputText("\n\n<b>Not verified:</b>");
         outputText("\n<i>" + ["albino","aqua","auburn","black","blonde","blue","bronzed","brown","dark","ebony","fair","gray","green","light","mahogany","olive","orange","pink","purple","red","russet","white","yellow","iridescent gray","leaf green","milky white","sandy blonde","red(hair)","flaxen(hair)","brown(hair)","black(hair)","gray(hair)","white(hair)","raven(hair)","snowy(hair)","pale(skin)"].join("</i>, <i>") + "</i>.");
         menu();
         addButton(0,"Back",this.colorPickerExit);
         addButton(5,"Skin",this.colorPickerSetMode,"skin");
         button(5).enabled = this.pickerMode != "skin";
         addButton(10,"Hair",this.colorPickerSetMode,"hair");
         button(10).enabled = this.pickerMode != "hair";
         addButton(1,"Sub 20 Hue",this.colorPickerSet,(h + 360 - 20) % 360,s,l);
         addButton(2,"Sub 1 Hue",this.colorPickerSet,(h + 360 - 1) % 360,s,l);
         addButton(3,"Add 1 Hue",this.colorPickerSet,(h + 1) % 360,s,l);
         addButton(4,"Add 20 Hue",this.colorPickerSet,(h + 20) % 360,s,l);
         addButton(6,"Sub 10 Sat",this.colorPickerSet,h,boundInt(0,s - 10,100),l);
         addButton(7,"Sub 1 Sat",this.colorPickerSet,h,boundInt(0,s - 1,100),l);
         addButton(8,"Add 1 Sat",this.colorPickerSet,h,boundInt(0,s + 1,100),l);
         addButton(9,"Add 10 Sat",this.colorPickerSet,h,boundInt(0,s + 10,100),l);
         addButton(11,"Sub 10 Lum ",this.colorPickerSet,h,s,boundInt(0,l - 10,100));
         addButton(12,"Sub 1 Lum ",this.colorPickerSet,h,s,boundInt(0,l - 1,100));
         addButton(13,"Add 1 Lum",this.colorPickerSet,h,s,boundInt(0,l + 1,100));
         addButton(14,"Add 10 Lum",this.colorPickerSet,h,s,boundInt(0,l + 10,100));
      }
      
      private function colorPickerSetMode(param1:String) : void
      {
         if(this.pickerMode == "skin")
         {
            player.skin.base.color = this.oldColor;
         }
         else if(this.pickerMode == "hair")
         {
            player.hairColor = this.oldColor;
         }
         this.pickerMode = param1;
         this.colorPickerRoot();
      }
      
      private function colorPickerSet(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:String = "$hsl(" + (param1 + 360) % 360 + "," + param2 + "," + param3 + ")";
         if(this.pickerMode == "skin")
         {
            player.skin.base.color = _loc4_;
         }
         else if(this.pickerMode == "hair")
         {
            player.hairColor = _loc4_;
         }
         this.colorPickerRoot();
      }
      
      private function colorPickerExit() : void
      {
         if(this.pickerMode == "skin")
         {
            player.skin.base.color = this.oldColor;
         }
         else if(this.pickerMode == "hair")
         {
            player.hairColor = this.oldColor;
         }
         this.styleHackMenu();
      }
      
      private function dumpPlayerData() : void
      {
         var _loc2_:Race = null;
         var _loc3_:int = 0;
         clearOutput();
         mainViewManager.showPlayerDoll(true);
         CoC.instance.playerAppearance.appearance(true);
         outputText("[pg]");
         var _loc1_:BodyData = player.bodyData();
         for each(_loc2_ in Races.AllRacesByName)
         {
            _loc3_ = _loc2_.totalScore(_loc1_);
            if(_loc3_ != 0)
            {
               outputText("<b>" + _loc2_.name + " score: " + _loc3_ + "</b>\n");
            }
         }
         flushOutputTextToGUI();
      }
      
      public function bodyPartEditorRoot(param1:Function = null) : void
      {
         var back:Function = param1;
         if(back != null)
         {
            this.bodyPartEditorBack = back;
         }
         if(this.bodyPartEditorBack == null)
         {
            this.bodyPartEditorBack = this.accessDebugMenu;
         }
         clearOutput();
         menu();
         if(this.bodyEditorControls)
         {
            mainView.removeElement(this.bodyEditorControls);
         }
         this.bodyEditorControls = new Block({
            "layoutConfig":{
               "type":"flow",
               "direction":"column",
               "gap":1
            },
            "x":MainView.SPRITE_X,
            "y":MainView.SPRITE_Y,
            "width":MainView.SPRITE_MAX_W
         });
         mainView.addElement(this.bodyEditorControls);
         this.dumpPlayerData();
         addButton(0,"Head",this.bodyPartEditorHead);
         addButton(1,"Skin & Hair",this.bodyPartEditorSkin);
         addButton(2,"Torso & Limbs",this.bodyPartEditorTorso);
         addButton(3,"AlrauneDebug",this.AlrauneDebug);
         addButton(14,"Back",function():void
         {
            if(bodyEditorControls)
            {
               mainView.removeElement(bodyEditorControls);
               bodyEditorControls = null;
            }
            bodyPartEditorBack();
         });
      }
      
      private function clearBeElements() : void
      {
         var _loc1_:* = this.bodyEditorControls.numElements;
         while(_loc1_-- > 0)
         {
            this.bodyEditorControls.removeElement(this.bodyEditorControls.getElementAt(_loc1_));
         }
      }
      
      private function addBeControl(param1:String, param2:DisplayObject) : void
      {
         var _loc3_:Block = new Block({"height":24});
         var _loc4_:* = MainView.Themes[settings.backgroundStyle];
         _loc3_.addTextField({
            "text":param1,
            "defaultTextFormat":{"color":_loc4_.statTextColor}
         });
         param2.x = this.bodyEditorControls.width * 2 / 5;
         param2.width = this.bodyEditorControls.width * 3 / 5;
         param2.visible = true;
         _loc3_.addElement(param2);
         this.bodyEditorControls.addElement(_loc3_);
      }
      
      private function addBeComboBox(param1:String, param2:Array, param3:*, param4:Function) : void
      {
         var i:int;
         var cb:ComboBox = null;
         var label:String = param1;
         var items:Array = param2;
         var selectedItem:* = param3;
         var callback:Function = param4;
         cb = new ComboBox();
         cb.items = items;
         i = 0;
         while(i < items.length)
         {
            if(selectedItem == items[i] || "data" in items[i] && items[i].data == selectedItem)
            {
               cb.selectedIndex = i;
               break;
            }
            i++;
         }
         cb.addEventListener(Event.SELECT,function(param1:Event):void
         {
            param1.preventDefault();
            callback(cb.selectedItem);
         });
         this.addBeControl(label,cb);
      }
      
      private function addBeTextInput(param1:String, param2:String, param3:Function) : void
      {
         var ti:InputText = null;
         var label:String = param1;
         var value:String = param2;
         var callback:Function = param3;
         ti = new InputText();
         ti.text = value;
         ti.addEventListener(Event.CHANGE,function(param1:Event):void
         {
            param1.preventDefault();
            callback(ti.text);
         });
         this.addBeControl(label,ti);
      }
      
      private function bodyPartEditorSkin() : void
      {
         var type:EnumValue = null;
         this.clearBeElements();
         this.addBeComboBox("Hair type",mapForComboBox(Hair.Types,"id"),Hair.Types[player.hairType],function(param1:*):void
         {
            player.hairType = param1.data.value;
            dumpPlayerData();
            tagDemosSkin();
         });
         this.addBeTextInput("Hair length","" + player.hairLength,function(param1:String):void
         {
            if(!isNaN(parseFloat(param1)))
            {
               player.hairLength = parseInt(param1);
               dumpPlayerData();
               tagDemosSkin();
            }
         });
         this.addBeComboBox("Skin coverage",SKIN_COVERAGE_CONSTANTS,player.skin.coverage,function(param1:*):void
         {
            player.skin.coverage = param1.data;
            dumpPlayerData();
            tagDemosSkin();
         });
         this.addBeComboBox("Base type",mapForComboBox(filterByProp(Skin.SkinTypes,"base",true),"id"),Skin.SkinTypes[player.skin.base.type],function(param1:*):void
         {
            player.skin.base.type = param1.data.value;
            dumpPlayerData();
            tagDemosSkin();
         });
         this.addBeComboBox("Base pattern",mapForComboBox(filterByProp(Skin.PatternTypes,"base",true),"id"),Skin.PatternTypes[player.skin.base.pattern],function(param1:*):void
         {
            player.skin.base.pattern = param1.data.value;
            dumpPlayerData();
            tagDemosSkin();
         });
         this.addBeComboBox("Base adj",SKIN_ADJ_CONSTANTS,player.skin.base.adj,function(param1:*):void
         {
            player.skin.base.adj = param1 == "(none)" ? "" : param1;
            dumpPlayerData();
            tagDemosSkin();
         });
         this.addBeComboBox("Coat type",mapForComboBox(filterByProp(Skin.SkinTypes,"coat",true),"id"),Skin.SkinTypes[player.skin.coat.type],function(param1:*):void
         {
            player.skin.coat.type = param1.data.value;
            dumpPlayerData();
            tagDemosSkin();
         });
         this.addBeComboBox("Coat pattern",mapForComboBox(filterByProp(Skin.PatternTypes,"coat",true),"id"),Skin.PatternTypes[player.skin.coat.pattern],function(param1:*):void
         {
            player.skin.coat.pattern = param1.data.value;
            dumpPlayerData();
            tagDemosSkin();
         });
         this.addBeComboBox("Coat adj",SKIN_ADJ_CONSTANTS,player.skin.coat.adj,function(param1:*):void
         {
            player.skin.coat.adj = param1 == "(none)" ? "" : param1;
            dumpPlayerData();
            tagDemosSkin();
         });
         for each(type in BodyMaterial.Types)
         {
            this.addBeComboBox(capitalizeFirstLetter(type.name) + " color1",COLOR_CONSTANTS,player.bodyMaterialColor1(type.value),curry(function(param1:int, param2:*):void
            {
               player.setBodyMaterialColor1(param1,param2);
               dumpPlayerData();
               tagDemosSkin();
            },type.value));
            this.addBeComboBox(capitalizeFirstLetter(type.name) + " color2",COLOR_CONSTANTS,player.bodyMaterialColor2(type.value),curry(function(param1:int, param2:*):void
            {
               player.setBodyMaterialColor2(param1,param2);
               dumpPlayerData();
               tagDemosSkin();
            },type.value));
         }
         menu();
         this.dumpPlayerData();
         this.tagDemosSkin();
         addButton(14,"Back",this.bodyPartEditorRoot);
      }
      
      private function tagDemosSkin() : void
      {
         outputText("[pg]");
         outputText(this.generateTagDemos("skin","skin base","skin coat","skin full","skin noadj","skin base.noadj","skin coat.noadj","skin full.noadj","skin notone","skin base.notone","skin coat.notone","skin full.notone","skin type","skin base.type","skin coat.type","skin full.type","skin color","skin base.color","skin coat.color","skin isare","skin base.isare","skin coat.isare","skin vs","skin base.vs","skin coat.vs","skinfurscales","color") + ".\n");
      }
      
      private function bodyPartEditorHead() : void
      {
         var faceTypes:Array;
         var tongueTypes:Array;
         var eyeTypes:Array;
         var earTypes:Array;
         var antennaeTypes:Array;
         var hornTypes:Array;
         var gillTypes:Array;
         var beardStyles:Array;
         this.clearBeElements();
         faceTypes = mapForComboBox(Face.Types,"id");
         this.addBeComboBox("Face type",faceTypes,Face.Types[player.facePart.type],function(param1:*):void
         {
            player.facePart.type = param1.data.value;
            dumpPlayerData();
         });
         tongueTypes = mapForComboBox(Tongue.Types,"id");
         this.addBeComboBox("Tongue type",tongueTypes,Tongue.Types[player.tongue.type],function(param1:*):void
         {
            player.tongue.type = param1.data.value;
            dumpPlayerData();
         });
         eyeTypes = mapForComboBox(Eyes.Types,"id");
         this.addBeComboBox("Eye type",eyeTypes,Eyes.Types[player.eyes.type],function(param1:*):void
         {
            player.eyes.type = param1.data.value;
            dumpPlayerData();
         });
         this.addBeComboBox("Eye color",COLOR_CONSTANTS,player.eyes.colour,function(param1:*):void
         {
            player.eyes.colour = param1;
            dumpPlayerData();
         });
         earTypes = mapForComboBox(Ears.Types,"id");
         this.addBeComboBox("Ear type",earTypes,Ears.Types[player.ears.type],function(param1:*):void
         {
            player.ears.type = param1.data.value;
            dumpPlayerData();
         });
         antennaeTypes = mapForComboBox(Antennae.Types,"id");
         this.addBeComboBox("Antennae type",antennaeTypes,Antennae.Types[player.antennae.type],function(param1:*):void
         {
            player.antennae.type = param1.data.value;
            dumpPlayerData();
         });
         hornTypes = mapForComboBox(Horns.Types,"id");
         this.addBeComboBox("Horns type",hornTypes,Horns.Types[player.horns.type],function(param1:*):void
         {
            player.horns.type = param1.data.value;
            dumpPlayerData();
         });
         this.addBeComboBox("Horn count",HORN_COUNT_CONSTANTS,player.horns.count,function(param1:*):void
         {
            player.horns.count = param1;
            dumpPlayerData();
         });
         gillTypes = mapForComboBox(Gills.Types,"id");
         this.addBeComboBox("Gills type",gillTypes,Gills.Types[player.gills.type],function(param1:*):void
         {
            player.gills.type = param1.data.value;
            dumpPlayerData();
         });
         beardStyles = mapForComboBox(Beard.Types,"id");
         this.addBeComboBox("Beard style",beardStyles,Beard.Types[player.beardStyle],function(param1:*):void
         {
            player.beardStyle = param1.data.value;
            dumpPlayerData();
         });
         this.addBeComboBox("Beard length",BEARD_LENGTH_CONSTANTS,player.beardLength,function(param1:*):void
         {
            player.beardLength = param1;
            dumpPlayerData();
         });
         menu();
         this.dumpPlayerData();
         addButton(14,"Back",this.bodyPartEditorRoot);
      }
      
      private function AlrauneDebug() : void
      {
         var _loc1_:int = 0;
         outputText("\n\nSet all cocks to tentacle and lower body to alraune!");
         if(player.cocks.length > 0)
         {
            player.killCocks(-1);
         }
         if(player.cocks.length == 0)
         {
            if(player.hasBalls())
            {
               player.balls = 0;
            }
            _loc1_ = 0;
            while(_loc1_ < 10)
            {
               transformations.CockStamen(_loc1_,7 + rand(7),1.5 + rand(10) / 10).applyEffect(false);
               _loc1_++;
            }
         }
         if(!player.hasStatusEffect(StatusEffects.AlrauneFlower))
         {
            player.createStatusEffect(StatusEffects.AlrauneFlower,0,0,0,0);
         }
         if(player.wings.type == Wings.PLANT)
         {
            player.wings.type = Wings.NONE;
         }
         player.lowerBody = LowerBody.PLANT_FLOWER;
         player.legCount = 12;
      }
      
      private function bodyPartEditorTorso() : void
      {
         var armTypes:Array;
         var clawTypes:Array;
         var tailTypes:Array;
         var wingTypes:Array;
         var legTypes:Array;
         var rearTypes:Array;
         this.clearBeElements();
         armTypes = mapForComboBox(Arms.Types,"id");
         this.addBeComboBox("Arm type",armTypes,Arms.Types[player.arms.type],function(param1:*):void
         {
            player.arms.type = param1.data.value;
            dumpPlayerData();
         });
         clawTypes = mapForComboBox(Claws.Types,"id");
         this.addBeComboBox("Claw type",clawTypes,Claws.Types[player.clawsPart.type],function(param1:*):void
         {
            player.clawsPart.type = param1.data.value;
            dumpPlayerData();
         });
         this.addBeComboBox("Claw color",COLOR_CONSTANTS,player.clawsPart.tone,function(param1:*):void
         {
            player.clawsPart.tone = param1;
            dumpPlayerData();
         });
         tailTypes = mapForComboBox(Tail.Types,"id");
         this.addBeComboBox("Tail type",tailTypes,Tail.Types[player.tail.type],function(param1:*):void
         {
            player.tail.type = param1.data.value;
            dumpPlayerData();
         });
         this.addBeComboBox("Tail count",TAIL_COUNT_CONSTANTS,player.tail.count,function(param1:*):void
         {
            player.tail.count = param1;
            dumpPlayerData();
         });
         wingTypes = mapForComboBox(Wings.Types,"id");
         this.addBeComboBox("Wing type",wingTypes,Wings.Types[player.wings.type],function(param1:*):void
         {
            player.wings.type = param1.data.value;
            dumpPlayerData();
         });
         this.addBeComboBox("Wing desc",WING_DESC_CONSTANTS,player.wings.desc,function(param1:*):void
         {
            player.wings.desc = param1;
            dumpPlayerData();
         });
         legTypes = mapForComboBox(LowerBody.Types,"id");
         this.addBeComboBox("Lower body type",legTypes,LowerBody.Types[player.lowerBodyPart.type],function(param1:*):void
         {
            player.lowerBodyPart.type = param1.data.value;
            bodyPartEditorTorso();
         });
         this.addBeComboBox("Leg count",LEG_COUNT_CONSTANTS,player.lowerBodyPart.legCount,function(param1:*):void
         {
            player.lowerBodyPart.legCount = param1;
            dumpPlayerData();
         });
         rearTypes = mapForComboBox(RearBody.Types,"id");
         this.addBeComboBox("Rear body type",rearTypes,RearBody.Types[player.rearBody.type],function(param1:*):void
         {
            player.rearBody.type = param1.data.value;
            dumpPlayerData();
         });
         menu();
         this.dumpPlayerData();
         addButton(14,"Back",this.bodyPartEditorRoot);
      }
      
      private function changeScorpionTail() : void
      {
         clearOutput();
         outputText("<b>Your tail is now that of a scorpion\'s. Currently, scorpion tail has no use but it will eventually be useful for stinging.</b>");
         player.tailType = Tail.SCORPION;
         player.tailVenom = 100;
         player.tailRecharge = 5;
         doNext(this.styleHackMenu);
      }
      
      private function getManticoreKit() : void
      {
         clearOutput();
         outputText("<b>You are now a Manticore!</b>");
         CoC.instance.transformations.FaceCat.applyEffect(false);
         player.ears.type = Ears.CAT;
         player.lowerBody = LowerBody.CAT;
         player.legCount = 2;
         player.skin.restore();
         CoC.instance.transformations.SkinFur().applyEffect(false);
         player.horns.type = Horns.DRACONIC_X2;
         player.horns.count = 4;
         player.wings.type = Wings.BAT_LIKE_LARGE;
         player.tailType = Tail.MANTICORE_PUSSYTAIL;
         player.tailVenom = 100;
         player.tailRecharge = 5;
         doNext(this.styleHackMenu);
      }
      
      private function getDragonneKit() : void
      {
         clearOutput();
         outputText("<b>You are now a Dragonne!</b>");
         CoC.instance.transformations.FaceCat.applyEffect(false);
         player.ears.type = Ears.CAT;
         player.tailType = Tail.CAT;
         player.lowerBody = LowerBody.CAT;
         player.legCount = 2;
         player.skin.restore();
         CoC.instance.transformations.SkinScales().applyEffect(false);
         player.tongue.type = Tongue.DRACONIC;
         player.horns.type = Horns.DRACONIC_X2;
         player.horns.count = 4;
         player.wings.type = Wings.DRACONIC_LARGE;
         doNext(this.styleHackMenu);
      }
      
      private function toggleMeaninglessCorruption() : void
      {
         clearOutput();
         if(flags[kFLAGS.CORRUPTION_TOLERANCE_MODE] == 0)
         {
            flags[kFLAGS.CORRUPTION_TOLERANCE_MODE] = 2;
            outputText("<b>Set CORRUPTION_TOLERANCE_MODE flag to 2.</b>");
         }
         else
         {
            flags[kFLAGS.CORRUPTION_TOLERANCE_MODE] = 0;
            outputText("<b>Set CORRUPTION_TOLERANCE_MODE flag to 0.</b>");
         }
      }
      
      private function resetNPCMenu() : void
      {
         clearOutput();
         outputText("Which NPC would you like to reset?");
         menu();
         if(flags[kFLAGS.URTA_COMFORTABLE_WITH_OWN_BODY] < 0 || flags[kFLAGS.URTA_QUEST_STATUS] == -1)
         {
            addButton(0,"Urta",this.resetUrta);
         }
         if(JojoScene.monk >= 5 || flags[kFLAGS.JOJO_DEAD_OR_GONE] > 0)
         {
            addButton(1,"Jojo",this.resetJojo);
         }
         if(flags[kFLAGS.EGG_BROKEN] > 0)
         {
            addButton(2,"Ember",this.resetEmber);
         }
         if(flags[kFLAGS.SHEILA_DISABLED] > 0 || flags[kFLAGS.SHEILA_DEMON] > 0 || flags[kFLAGS.SHEILA_CITE] < 0 || flags[kFLAGS.SHEILA_CITE] >= 6)
         {
            addButton(6,"Sheila",this.resetSheila);
         }
         addButton(14,"Back",this.accessDebugMenu);
      }
      
      private function resetUrta() : void
      {
         clearOutput();
         outputText("Did you do something wrong and get Urta heartbroken or did you fail Urta\'s quest? You can reset if you want to.");
         doYesNo(this.reallyResetUrta,this.resetNPCMenu);
      }
      
      private function reallyResetUrta() : void
      {
         clearOutput();
         if(flags[kFLAGS.URTA_QUEST_STATUS] == -1)
         {
            outputText("Somehow, you have a feeling that Urta somehow went back to Tel\'Adre.  ");
            flags[kFLAGS.URTA_QUEST_STATUS] = 0;
         }
         if(flags[kFLAGS.URTA_COMFORTABLE_WITH_OWN_BODY] < 0)
         {
            outputText("You have a feeling that Urta finally got over with her depression and went back to normal.  ");
            flags[kFLAGS.URTA_COMFORTABLE_WITH_OWN_BODY] = 0;
         }
         doNext(this.resetNPCMenu);
      }
      
      private function resetSheila() : void
      {
         clearOutput();
         outputText("Did you do something wrong with Sheila? Turned her into demon? Lost the opportunity to get her lethicite? No problem, you can just reset her!");
         doYesNo(this.reallyResetSheila,this.resetNPCMenu);
      }
      
      private function reallyResetSheila() : void
      {
         clearOutput();
         if(flags[kFLAGS.SHEILA_DISABLED] > 0)
         {
            outputText("You can finally encounter Sheila again!  ");
            flags[kFLAGS.SHEILA_DISABLED] = 0;
         }
         if(flags[kFLAGS.SHEILA_DEMON] > 0)
         {
            outputText("Sheila is no longer a demon; she is now back to normal.  ");
            flags[kFLAGS.SHEILA_DEMON] = 0;
            flags[kFLAGS.SHEILA_CORRUPTION] = 30;
         }
         if(flags[kFLAGS.SHEILA_CITE] < 0)
         {
            outputText("Any lost Lethicite opportunity is now regained.  ");
            flags[kFLAGS.SHEILA_CITE] = 0;
         }
         doNext(this.resetNPCMenu);
      }
      
      private function resetJojo() : void
      {
         clearOutput();
         outputText("Did you do something wrong with Jojo? Corrupted him? Accidentally removed him from the game? No problem!");
         doYesNo(this.reallyResetJojo,this.resetNPCMenu);
      }
      
      private function reallyResetJojo() : void
      {
         clearOutput();
         if(JojoScene.monk > 1)
         {
            outputText("Jojo is no longer corrupted!  ");
            JojoScene.monk = JojoScene.JOJO_NOT_MET;
         }
         if(flags[kFLAGS.JOJO_DEAD_OR_GONE] > 0)
         {
            outputText("Jojo has respawned.  ");
            flags[kFLAGS.JOJO_DEAD_OR_GONE] = 0;
         }
         doNext(this.resetNPCMenu);
      }
      
      private function resetEmber() : void
      {
         clearOutput();
         outputText("Did you destroy the egg containing Ember? Want to restore the egg so you can take it?");
         doYesNo(this.reallyResetEmber,this.resetNPCMenu);
      }
      
      private function reallyResetEmber() : void
      {
         clearOutput();
         if(flags[kFLAGS.EGG_BROKEN] > 0)
         {
            outputText("Egg is now restored. Go find it in swamp! And try not to destroy it next time.  ");
            flags[kFLAGS.EGG_BROKEN] = 0;
         }
         doNext(this.resetNPCMenu);
      }
      
      private function abortPregnancy() : void
      {
         clearOutput();
         outputText("You feel as if something\'s dissolving inside your womb. Liquid flows out of your [vagina] and your womb feels empty now. <b>You are no longer pregnant!</b>");
         player.knockUpForce();
         player.knockUpForce(0,0,1);
         doNext(this.accessDebugMenu);
      }
      
      private function flagEditor() : void
      {
         clearOutput();
         menu();
         outputText("This is the Flag Editor.  You can edit flags from here.  For flags reference, look at kFLAGS.as class file.  Please input any number from 0 to 2999.");
         outputText("\n\n<b>WARNING: This might screw up your save file so backup your saves before using this!</b>");
         mainView.nameBox.visible = true;
         mainView.nameBox.width = 165;
         mainView.nameBox.text = "";
         mainView.nameBox.maxChars = 4;
         mainView.nameBox.restrict = "0-9";
         addButton(0,"OK",this.editFlag);
         addButton(4,"Done",this.accessDebugMenu);
         mainView.nameBox.x = mainView.mainText.x + 5;
         mainView.nameBox.y = mainView.mainText.y + 3 + mainView.mainText.textHeight;
      }
      
      private function editFlag() : void
      {
         var _loc1_:int = int(mainView.nameBox.text);
         clearOutput();
         menu();
         if(_loc1_ < 0 || _loc1_ >= 3000)
         {
            mainView.nameBox.visible = false;
            outputText("That flag does not exist!");
            doNext(this.flagEditor);
            return;
         }
         mainView.nameBox.visible = true;
         mainView.nameBox.x = mainView.mainText.x + 5;
         mainView.nameBox.y = mainView.mainText.y + 3 + mainView.mainText.textHeight;
         mainView.nameBox.maxChars = 127;
         mainView.nameBox.restrict = null;
         mainView.nameBox.text = flags[_loc1_];
         addButton(0,"Save",this.saveFlag,_loc1_);
         addButton(1,"Discard",this.flagEditor);
      }
      
      private function saveFlag(param1:int = 0) : void
      {
         var _loc2_:* = Number(mainView.nameBox.text);
         if(_loc2_ is Number || _loc2_ is int)
         {
            flags[param1] = _loc2_;
         }
         else
         {
            flags[param1] = mainView.nameBox.text;
         }
         this.flagEditor();
      }
      
      public function startLightsOut(param1:Function = null, param2:Function = null) : void
      {
         clearOutput();
         outputText("Test puzzle!");
         outputText("\n\nThis is the same type used in Stellar Tether bomb puzzle in TiTS.");
         if(param1 == null)
         {
            param1 = this.accessDebugMenu;
         }
         this.lightsOutVictoryFunction = param1;
         if(param2 == null)
         {
            param2 = this.accessDebugMenu;
         }
         this.lightsOutFailureFunction = param2;
         menu();
         this.lightsArray = [];
         var _loc3_:int = 0;
         while(_loc3_ < 15)
         {
            this.lightsArray[_loc3_] = false;
            addButton(_loc3_," ",this.toggleLight,_loc3_);
            _loc3_++;
         }
         var _loc4_:Array = [1,5,6,9,10,11,12,13];
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            this.lightsArray[_loc4_[_loc3_]] = true;
            addButton(_loc4_[_loc3_],"XXXXXXXX",this.toggleLight,_loc4_[_loc3_]);
            _loc3_++;
         }
      }
      
      public function testVictoryFunc() : void
      {
         clearOutput();
         outputText("A winner is you! A horsecock for your butt as tribute!");
         menu();
         addButton(0,"Next",this.accessDebugMenu);
      }
      
      public function testFailureFunc() : void
      {
         clearOutput();
         outputText("You failed. Try again?");
         menu();
         addButton(0,"Yes",this.startLightsOut,this.testVictoryFunc,this.testFailureFunc);
         addButton(1,"No",this.accessDebugMenu);
      }
      
      public function toggleSlot(param1:int) : void
      {
         this.lightsArray[param1] = !this.lightsArray[param1];
         if(this.lightsArray[param1])
         {
            mainView.setButtonText(param1,"XXXXXXXX");
         }
         else
         {
            mainView.setButtonText(param1,"");
         }
      }
      
      public function toggleLight(param1:int) : void
      {
         this.toggleSlot(param1);
         this.toggleNearby(param1);
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = true;
         var _loc4_:int = 0;
         while(_loc4_ < 15)
         {
            if(this.lightsArray[_loc4_] == 1)
            {
               _loc2_ = false;
            }
            if(this.lightsArray[_loc4_] == 0)
            {
               _loc3_ = false;
            }
            _loc4_++;
         }
         if(_loc3_)
         {
            this.lightsOutFailureFunction();
         }
         if(_loc2_)
         {
            this.lightsOutVictoryFunction();
         }
      }
      
      public function toggleNearby(param1:int) : void
      {
         var _loc2_:int = param1 % 5;
         var _loc3_:int = param1 / 5;
         if(_loc2_ > 0)
         {
            this.toggleSlot(param1 - 1);
         }
         if(_loc2_ < 4)
         {
            this.toggleSlot(param1 + 1);
         }
         if(_loc3_ > 0)
         {
            this.toggleSlot(param1 - 5);
         }
         if(_loc3_ < 2)
         {
            this.toggleSlot(param1 + 5);
         }
      }
   }
}

