package classes.Scenes.Combat
{
   import classes.BodyParts.Arms;
   import classes.BodyParts.Face;
   import classes.BodyParts.LowerBody;
   import classes.BodyParts.RearBody;
   import classes.BodyParts.Tail;
   import classes.BodyParts.Wings;
   import classes.CoC;
   import classes.CoC_Settings;
   import classes.GlobalFlags.kFLAGS;
   import classes.IMutations.IMutationsLib;
   import classes.Items.Weapons.Tidarion;
   import classes.PerkLib;
   import classes.Races;
   import classes.Saves;
   import classes.Scenes.Areas.VolcanicCrag.HellcatKasha;
   import classes.Scenes.Dungeons.D3.*;
   import classes.Scenes.NPCs.ZenniBoss;
   import classes.Scenes.SceneLib;
   import classes.StatusEffectClass;
   import classes.StatusEffects;
   import classes.internals.SaveableState;
   import coc.view.ButtonData;
   import coc.view.ButtonDataList;
   import coc.view.CoCButton;
   
   public class CombatUI extends BaseCombatContent implements SaveableState
   {
      
      public static var useNewMenu:Boolean = true;
      
      private var magspButtons:ButtonDataList = new ButtonDataList();
      
      private var physpButtons:ButtonDataList = new ButtonDataList();
      
      private var spellBookButtons:ButtonDataList = new ButtonDataList();
      
      private var whiteSpellButtons:ButtonDataList = new ButtonDataList();
      
      private var blackSpellButtons:ButtonDataList = new ButtonDataList();
      
      private var greySpellButtons:ButtonDataList = new ButtonDataList();
      
      private var hexSpellButtons:ButtonDataList = new ButtonDataList();
      
      private var divineSpellButtons:ButtonDataList = new ButtonDataList();
      
      private var necroSpellButtons:ButtonDataList = new ButtonDataList();
      
      private var bloodSpellButtons:ButtonDataList = new ButtonDataList();
      
      private var greenSpellButtons:ButtonDataList = new ButtonDataList();
      
      private var soulforceButtons:ButtonDataList = new ButtonDataList();
      
      private var eAspectButtons:ButtonDataList = new ButtonDataList();
      
      private var otherButtons:ButtonDataList = new ButtonDataList();
      
      public var favMap:Object = {};
      
      public var favCount:int = 5;
      
      public var favSkills:Array = [null,null,null,null,null];
      
      public var favLastSkills:Array = [null,null,null,null,null];
      
      private var manualMode:Boolean = false;
      
      public function CombatUI()
      {
         super();
         Saves.registerSaveableState(this);
      }
      
      public function stateObjectName() : String
      {
         return "CombatUI";
      }
      
      public function resetState() : void
      {
         this.favMap = {};
         this.favCount = 5;
         this.favSkills = ["Melee Attack","Ranged Attack","Tease","Items","Wait"];
         this.favLastSkills = [null,null,null,null,null];
      }
      
      public function saveToObject() : Object
      {
         return {
            "favSkills":this.favSkills,
            "favLastSkills":this.favLastSkills,
            "favCount":this.favCount
         };
      }
      
      public function loadFromObject(param1:Object, param2:Boolean) : void
      {
         if(param1)
         {
            this.favSkills = param1.favSkills as Array;
            this.favLastSkills = param1.favLastSkills as Array;
            this.favCount = intOr(param1.favCount,5);
            if(Boolean(this.favSkills && this.favSkills.length == this.favCount) && Boolean(this.favLastSkills) && this.favLastSkills.length == 10 - this.favCount)
            {
               this.favSkills = this.favSkills.slice();
               this.favLastSkills = this.favLastSkills.slice();
            }
            else
            {
               this.resetState();
            }
         }
         else
         {
            this.resetState();
         }
      }
      
      public function setFavCount(param1:int) : void
      {
         this.favCount = boundInt(0,param1,10);
         this.favSkills = this.favSkills.concat(this.favLastSkills);
         this.favLastSkills = this.favSkills.slice(this.favCount);
         this.favSkills = this.favSkills.slice(0,this.favCount);
      }
      
      public function modFavCountMenu(param1:Function) : void
      {
         var i:int;
         var back:Function = param1;
         clearOutput();
         outputText("Current settings: \n" + this.favCount + " slot(s) for favourite skills\n" + (10 - this.favCount) + " slot(s) for last used skills.\n\nSet favourite slot count to:");
         menu();
         i = 0;
         while(i <= 10)
         {
            button(i).show(String(i),curry(this.modFavCount,i,back),"" + i + " favourite(s) / " + (10 - i) + " last used");
            i++;
         }
         button(13).show("Manual Mode",function():void
         {
            manualMode = !manualMode;
            back();
         },"(Useful for mobile mode) Toggle Manual Menu Edit mode to add abilities to favourites (or remove) when you click the button.");
         button(14).show("Back",back).icon("Back");
      }
      
      private function modFavCount(param1:int, param2:Function) : void
      {
         this.setFavCount(param1);
         param2();
      }
      
      public function favBdImpl(param1:ButtonData, param2:String) : void
      {
         var i:int;
         var cb:Function = null;
         var bd:ButtonData = param1;
         var skillId:String = param2;
         if(!useNewMenu)
         {
            return;
         }
         if(skillId in this.favMap)
         {
            return;
         }
         this.favMap[skillId] = bd;
         cb = bd.callback;
         bd.callback = function():void
         {
            favClick(skillId,cb);
         };
         i = this.favSkills.indexOf(skillId);
         if(i >= 0)
         {
            bd.cornerLabelText = "*" + (i + 1);
            bd.toolTipText += "\n\nShift+click to remove from favourites";
         }
         else
         {
            bd.cornerLabelText = "*";
            bd.toolTipText += "\n\nShift+click to add to favourites";
         }
         bd.clickOnDisabled = true;
      }
      
      public function favImpl(param1:CoCButton, param2:String) : void
      {
         if(!useNewMenu)
         {
            return;
         }
         var _loc3_:ButtonData = new ButtonData().fromButton(param1);
         this.favBdImpl(_loc3_,param2);
         _loc3_.applyTo(param1);
      }
      
      private function addToFavs(param1:String) : void
      {
         var _loc2_:int = this.favSkills.indexOf(null);
         if(_loc2_ >= 0)
         {
            CoCButton.lastClicked.cornerLabelText = "*" + (_loc2_ + 1);
            this.favSkills[_loc2_] = param1;
         }
         _loc2_ = this.favLastSkills.indexOf(param1);
         if(_loc2_ >= 0)
         {
            this.favLastSkills.splice(_loc2_,1);
            this.favLastSkills.push(null);
         }
         if(inMenu("CombatUI.mainMenu"))
         {
            this.mainMenu();
         }
      }
      
      private function removeFromFavs(param1:String) : void
      {
         var _loc2_:int = this.favSkills.indexOf(param1);
         if(_loc2_ < 0)
         {
            return;
         }
         CoCButton.lastClicked.cornerLabelText = "*";
         if(inMenu("CombatUI.mainMenu"))
         {
            CoCButton.lastClicked.showDisabled("","Shift+click an ability to favourite it","Favourite slot " + (_loc2_ + 1));
         }
         this.favSkills[_loc2_] = null;
      }
      
      private function addToLastFav(param1:String) : void
      {
         if(this.favCount >= 10)
         {
            return;
         }
         var _loc2_:int = this.favSkills.indexOf(param1);
         if(_loc2_ < 0)
         {
            _loc2_ = this.favLastSkills.indexOf(param1);
            if(_loc2_ < 0)
            {
               this.favLastSkills.pop();
               this.favLastSkills.unshift(param1);
            }
            else if(_loc2_ > 0)
            {
               this.favLastSkills.splice(_loc2_,1);
               this.favLastSkills.unshift(param1);
            }
         }
      }
      
      private function favClick(param1:String, param2:Function) : void
      {
         if(this.manualMode)
         {
            this.favManualMenu(param1,param2);
            return;
         }
         if(shiftKeyDown)
         {
            if(this.favSkills.indexOf(param1) < 0)
            {
               this.addToFavs(param1);
            }
            else
            {
               this.removeFromFavs(param1);
            }
            return;
         }
         if(!CoCButton.lastClicked.enabled)
         {
            return;
         }
         this.addToLastFav(param1);
         param2();
      }
      
      private function favManualMenu(param1:String, param2:Function) : void
      {
         var skillId:String = param1;
         var callback:Function = param2;
         var i:int = this.favSkills.indexOf(skillId);
         clearOutput();
         outputText("You\'re in <b>Manual Menu Edit</b> mode. You\'ve clicked button \'" + skillId + "\'.\n");
         outputText("\n<b>Invoke Cont</b> - invoke the \'" + skillId + "\' ability/submenu, stay in edit mode.");
         outputText("\n<b>Invoke End</b> - invoke the \'" + skillId + "\' ability/submenu, leave edit mode.");
         outputText("\n<b>Fav Cont</b> - add \'" + skillId + "\' to favourites, stay in edit mode.");
         outputText("\n<b>Fav End</b> - add \'" + skillId + "\' to favourites, leave edit mode.");
         outputText("\n<b>Unfav Cont</b> - remove \'" + skillId + "\' from favourites, stay in edit mode.");
         outputText("\n<b>Unfav End</b> - remove \'" + skillId + "\' from favourites, leave edit mode.");
         menu();
         button(0).show("Invoke Cont",function():void
         {
            addToLastFav(skillId);
            clearOutput();
            callback();
         });
         button(5).show("Invoke End",function():void
         {
            manualMode = false;
            addToLastFav(skillId);
            clearOutput();
            callback();
         });
         button(1).show("Fav Cont",function():void
         {
            addToFavs(skillId);
            mainMenu();
         }).disableIf(i >= 0).disableIf(this.favSkills.indexOf(null) < 0,"All favoutire slots busy!");
         button(6).show("Fav End",function():void
         {
            manualMode = false;
            addToFavs(skillId);
            mainMenu();
         }).disableIf(i >= 0).disableIf(this.favSkills.indexOf(null) < 0,"All favoutire slots busy!");
         button(2).show("Unfav Cont",function():void
         {
            removeFromFavs(skillId);
            mainMenu();
         }).disableIf(i < 0);
         button(7).show("Unfav End",function():void
         {
            manualMode = false;
            removeFromFavs(skillId);
            mainMenu();
         }).disableIf(i < 0);
         button(14).show("Back",this.mainMenu);
      }
      
      public function mainMenu() : void
      {
         var btnMelee:ButtonData;
         var btnRanged:ButtonData;
         var btnTease:ButtonData;
         var btnWait:ButtonData;
         var btnItems:ButtonData;
         var btnPSpecials:ButtonData;
         var btnMSpecials:ButtonData;
         var btnMagic:ButtonData;
         var btnSoulskills:ButtonData;
         var btnOther:ButtonData;
         var btnSpecial1:ButtonData;
         var btnSpecial2:ButtonData;
         var btnSpecial3:ButtonData;
         var btnFantasize:ButtonData;
         var btnRun:ButtonData;
         var playerBusy:Boolean;
         var customMenu:Boolean;
         var btnSkillsNew:ButtonData;
         var btnOtherNew:ButtonData;
         var text:String = null;
         var i:int = 0;
         var bd:ButtonData = null;
         var weapon:String = null;
         var nextCompanion:int = 0;
         var strKiha:Number = NaN;
         var meleeAtkKiha:Number = NaN;
         var vampireBiteDuringGrapple:Function = function(param1:int):void
         {
            if(player.perkv1(IMutationsLib.HollowFangsIM) >= 2)
            {
               addButton(param1,"Bite",combat.VampiricBite).hint("Suck on the blood of an opponent. \n\nFatigue Cost: " + physicalCost(20) + "");
               if(player.fatigueLeft() <= combat.physicalCost(20))
               {
                  button(param1).disable("You are too tired to bite " + monster.a + " [monster name].");
               }
            }
         };
         var vampireBiteDuringGrappleBreakHypnosis:Function = function(param1:int):void
         {
            if(player.perkv1(IMutationsLib.HollowFangsIM) >= 2)
            {
               addButton(param1,"Bite",combat.VampiricBite).hint("Suck on the blood of an opponent. Break hypnosis! \n\nFatigue Cost: " + physicalCost(20) + "");
               if(player.fatigueLeft() <= combat.physicalCost(20))
               {
                  button(param1).disable("You are too tired to bite " + monster.a + " [monster name].");
               }
            }
         };
         var vampireBiteDuringGrappleV:Function = function(param1:int):void
         {
            if(player.faceType == Face.VAMPIRE || player.perkv1(IMutationsLib.HollowFangsIM) >= 1)
            {
               addButton(param1,"Bite",combat.VampiricBite).hint("Suck on the blood of an opponent. \n\nFatigue Cost: " + physicalCost(20) + "");
               if(player.fatigueLeft() <= combat.physicalCost(20))
               {
                  button(param1).disable("You are too tired to bite " + monster.a + " [monster name].");
               }
            }
            else
            {
               addButtonDisabled(param1,"Bite","If only you had fangs.");
            }
         };
         this.favMap = {};
         menu("CombatUI.mainMenu");
         this.magspButtons.clear();
         this.physpButtons.clear();
         this.spellBookButtons.clear();
         this.whiteSpellButtons.clear();
         this.blackSpellButtons.clear();
         this.greySpellButtons.clear();
         this.hexSpellButtons.clear();
         this.divineSpellButtons.clear();
         this.necroSpellButtons.clear();
         this.bloodSpellButtons.clear();
         this.greenSpellButtons.clear();
         this.soulforceButtons.clear();
         this.eAspectButtons.clear();
         this.otherButtons.clear();
         btnMelee = new ButtonData().icon("A_Melee");
         btnRanged = new ButtonData().icon("A_Ranged");
         btnTease = new ButtonData().icon("A_Tease");
         btnWait = new ButtonData();
         btnItems = new ButtonData().icon("A_Items");
         btnPSpecials = new ButtonData().hide();
         btnMSpecials = new ButtonData().hide();
         btnMagic = new ButtonData().hide().icon("A_Magic");
         btnSoulskills = new ButtonData().hide();
         btnOther = new ButtonData().hide();
         btnSpecial1 = new ButtonData().hide();
         btnSpecial2 = new ButtonData().hide();
         btnSpecial3 = new ButtonData().hide();
         btnFantasize = new ButtonData();
         btnRun = new ButtonData();
         if(flags[kFLAGS.ELEMENTAL_CONJUER_SUMMONS] == 2 || flags[kFLAGS.ELEMENTAL_CONJUER_SUMMONS] == 4)
         {
            btnMelee.show("E.Attack",combat.basicElementalAttack,"Command your elemental to attack the enemy.  Damage it will deal is affected by your wisdom and intelligence.").icon("A_Melee");
            if(combat.isEnemyInvisible)
            {
               btnMelee.disable("You cannot use command your elemental to attack an opponent you cannot see or target.");
            }
         }
         else if(player.isInGoblinMech() || player.isInNonGoblinMech())
         {
            weapon = "";
            if(player.isInGoblinMech())
            {
               weapon = "saw blade";
            }
            if(player.vehicles == vehicles.HB_MECH)
            {
               weapon = "twin power blades";
            }
            if(monster.isFlying())
            {
               if(player.isFlying())
               {
                  btnMelee.show("Attack",combat.basemechmeleeattacks,"Attempt to attack the enemy with your mech " + weapon + ".  Damage done is determined by your strength and weapon.").icon("A_Melee");
               }
               else
               {
                  btnMelee.disable("No way you could reach enemy in air with melee attacks.");
               }
               if(combat.isEnemyInvisible)
               {
                  btnRanged.disable("You cannot use shoot an opponent you cannot see or target.");
               }
            }
            else
            {
               btnMelee.show("Attack",combat.basemechmeleeattacks,"Attempt to attack the enemy with your mech " + weapon + ".  Damage done is determined by your strength and weapon.").icon("A_Melee");
            }
            if(combat.isEnemyInvisible)
            {
               btnMelee.disable("You cannot use attack an opponent you cannot see or target.");
            }
         }
         else if((player.isStaffTypeWeapon() || player.weapon.isWandType() || player.weaponOff.isWandType() || player.isPartiallyStaffTypeWeapon()) && player.weapon != weapons.TIDAR && player.weaponOff != weapons.TIDAR && player.hasPerk(PerkLib.StaffChanneling) && Boolean(flags[kFLAGS.STAFF_CHANNELING_MODE]))
         {
            if(Boolean(!Wings.Types[player.wings.type].canFly && Arms.Types[player.arms.type].canFly) && Boolean(player.isFlying) && player.statusEffectv2(StatusEffects.Flying) == 0)
            {
               btnMelee.disable("No way you could use your melee weapon with those arms while flying.");
            }
            else if(player.hasPerk(PerkLib.ElementalBolt))
            {
               btnMelee.show("E.Bolt",combat.magic.spellElementalBolt,"Attempt to attack the enemy with elemental bolt from your [weapon].  Damage done is determined by your intelligence, wisdom and weapon.").icon("A_Melee");
            }
            else
            {
               btnMelee.show("M.Bolt",combat.magic.spellMagicBolt,"Attempt to attack the enemy with magic bolt from your [weapon].  Damage done is determined by your intelligence, wisdom and weapon.").icon("A_Melee");
            }
         }
         else if(player.hasStatusEffect(StatusEffects.Gallop))
         {
            btnMelee.disable("No way you could hit enemy with melee attacks while galloping. Unless you stop for a moment or two.");
         }
         else if(monster.isFlying())
         {
            if(player.isFlying() || monster.hasStatusEffect(StatusEffects.RootOfTheIssue) || player.haveThrowableMeleeWeapon() || player.weapon.isWhipType() || player.weaponOff.isWhipType() || player.weapon.isRibbonType() || player.weaponOff.isRibbonType() || player.pcCanSkywalk() || Boolean((player.isStaffTypeWeapon() || player.weapon.isWandType() || player.weaponOff.isWandType() || player.isPartiallyStaffTypeWeapon()) && player.hasPerk(PerkLib.StaffChanneling)) && Boolean(flags[kFLAGS.STAFF_CHANNELING_MODE]))
            {
               if(player.isFlying() || monster.hasStatusEffect(StatusEffects.RootOfTheIssue) || player.pcCanSkywalk())
               {
                  if(player.hasPerk(PerkLib.AerialCombat) || player.haveThrowableMeleeWeapon() || player.weapon.isWhipType() || player.weaponOff.isWhipType() || player.weapon.isRibbonType() || player.weaponOff.isRibbonType())
                  {
                     if(!Wings.Types[player.wings.type].canFly && Boolean(Arms.Types[player.arms.type].canFly))
                     {
                        btnMelee.disable("No way you could use your melee weapon with those arms while flying.");
                     }
                     else
                     {
                        btnMelee.show("Attack",combat.basemeleeattacks,"Attempt to attack the enemy with your " + player.weaponName + ".  Damage done is determined by your strength and weapon.").icon("A_Melee");
                     }
                  }
                  else
                  {
                     btnMelee.disable("No way you could hit enemy with melee attacks while flying. Req. Aerial Combat perk or having melee weapon that could be used for range attack too.");
                  }
               }
               else if((player.isStaffTypeWeapon() || player.weapon.isWandType() || player.weaponOff.isWandType() || player.isPartiallyStaffTypeWeapon()) && player.hasPerk(PerkLib.StaffChanneling) && Boolean(flags[kFLAGS.STAFF_CHANNELING_MODE]))
               {
                  if(player.hasPerk(PerkLib.ElementalBolt))
                  {
                     btnMelee.show("E.Bolt",combat.magic.spellElementalBolt,"Attempt to attack the enemy with elemental bolt from your [weapon].  Damage done is determined by your intelligence and weapon.").icon("A_Melee");
                  }
                  else
                  {
                     btnMelee.show("M.Bolt",combat.magic.spellMagicBolt,"Attempt to attack the enemy with magic bolt from your [weapon].  Damage done is determined by your intelligence and weapon.").icon("A_Melee");
                  }
               }
               else
               {
                  btnMelee.show("Attack",combat.basemeleeattacks,"Attempt to attack the enemy with your " + player.weaponName + ".  Damage done is determined by your strength and weapon.").icon("A_Melee");
               }
            }
            else
            {
               btnMelee.disable("No way you could reach enemy in air with melee attacks. Unless you have melee weapon that could be used for range attack too.");
            }
         }
         else
         {
            btnMelee.show("Attack",combat.basemeleeattacks,"Attempt to attack the enemy with your " + player.weaponName + ".  Damage done is determined by your strength and weapon.").icon("A_Melee");
         }
         if((combat.isEnemyInvisible || monster.hasStatusEffect(StatusEffects.MaddeningTune)) && !player.hasPerk(PerkLib.TrueSeeing))
         {
            btnMelee.disable("You cannot use attack on opponent you cannot see or target.");
         }
         if(monster is HellcatKasha)
         {
            btnMelee.disable("The kasha is moving around too fast and too far for you to hit her. She is always keeping just enough distance to strike with her whip.");
         }
         switch(player.weaponRangePerk)
         {
            case "Bow":
               btnRanged.show("Bow",combat.fireBow,"Attempt to attack the enemy with your " + player.weaponRangeName + ".  Damage done is determined by your speed and weapon.").icon("A_Ranged");
               if(combat.isEnemyInvisible)
               {
                  btnRanged.disable("You cannot use shoot an opponent you cannot see or target.");
               }
               break;
            case "Crossbow":
               btnRanged.show("Crossbow",combat.fireBow,"Attempt to attack the enemy with your " + player.weaponRangeName + ".  Damage done is determined only by your weapon.").icon("A_Ranged");
               if(combat.isEnemyInvisible)
               {
                  btnRanged.disable("You cannot use shoot an opponent you cannot see or target.");
               }
               break;
            case "Throwing":
               btnRanged.show("Throw",combat.fireBow,"Attempt to throw " + player.weaponRangeName + " at enemy.  Damage done is determined by your strength and weapon.").icon("A_Ranged");
               if(player.ammo <= 0 && player.weaponRange != weaponsrange.SHUNHAR)
               {
                  btnRanged.disable("You have used all your throwing weapons in this fight.");
               }
               if(combat.isEnemyInvisible)
               {
                  btnRanged.disable("You cannot use shoot an opponent you cannot see or target.");
               }
               break;
            case "Pistol":
            case "Rifle":
            case "2H Firearm":
            case "Dual Firearms":
            case "Dual 2H Firearms":
               if(player.ammo <= 0)
               {
                  btnRanged.show("Reload",combat.reloadWeapon1,"Your " + player.weaponRangeName + " is out of ammo.  You\'ll have to reload it before attack.").icon("A_Ranged");
               }
               else
               {
                  btnRanged.show("Shoot",combat.fireBow,"Fire a round at your opponent with your " + player.weaponRangeName + "!  Damage done is determined only by your weapon. <b>AMMO LEFT: " + player.ammo + "</b>").icon("A_Ranged");
               }
               if(combat.isEnemyInvisible)
               {
                  btnRanged.disable("You cannot use shoot an opponent you cannot see or target.").icon("GenericWeapon_Bow");
               }
               break;
            default:
               btnRanged.showDisabled("Shoot","You cannot use ranged combat without a ranged weapon equipped").icon("A_Ranged");
               if(combat.isEnemyInvisible)
               {
                  btnRanged.disable("You cannot use shoot an opponent you cannot see or target.");
               }
         }
         if(player.isFlying() && (Boolean(!Wings.Types[player.wings.type].canFly) && Boolean(Arms.Types[player.arms.type].canFly)))
         {
            btnRanged.disable("It would be rather difficult to aim while flapping your arms.");
         }
         if(player.hasStatusEffect(StatusEffects.Gallop) && !player.hasPerk(PerkLib.CentaurHunterStyleMovingShot))
         {
            btnRanged.disable("It would be rather difficult to aim while galloping.");
         }
         if(player.isInGoblinMech())
         {
            if(player.hasKeyItem("Repeater Gun") >= 0 || player.hasKeyItem("Machine Gun MK1") >= 0 || player.hasKeyItem("Machine Gun MK2") >= 0 || player.hasKeyItem("Machine Gun MK3") >= 0 || player.hasKeyItem("Machine Gun MK4") >= 0 || player.hasKeyItem("Machine Gun MK5") >= 0 || player.hasKeyItem("Machine Gun MK6") >= 0)
            {
               if(player.isFirearmTypeWeapon())
               {
                  if(player.isUsingGoblinMechFriendlyFirearms())
                  {
                     btnRanged.show("Shoot",combat.fireBow,"Fire a round at your opponent with your " + player.weaponRangeName + "!  Damage done is determined only by your weapon. <b>AMMO LEFT: " + player.ammo + "</b>").icon("A_Ranged");
                  }
                  else
                  {
                     btnRanged.disable("Your firearms are not compatibile with the current piloted mech.");
                  }
               }
               else
               {
                  btnRanged.disable("You could use your ranged weapon while piloting the goblin mech if you have firearms.");
               }
            }
            else
            {
               btnRanged.disable("There is no way you could use your ranged weapon while piloting the goblin mech.");
            }
            if(combat.isEnemyInvisible)
            {
               btnRanged.disable("You cannot use shoot an opponent you cannot see or target.");
            }
         }
         if(player.vehicles == vehicles.HB_MECH)
         {
            if(player.isUsingHowlingBansheeMechFriendlyRangeWeapons())
            {
               btnRanged.show("Shoot",combat.fireBow,"Attempt to attack the enemy with your mech\'s inbuilt ranged weapons.  Damage done is determined by your speed and weapon.").icon("A_Ranged");
            }
            else
            {
               btnRanged.disable("Your range weapon is not compatibile to be used with current piloted mech.");
            }
         }
         if(player.hasPerk(PerkLib.ElementalBody) && (player.weaponRangePerk == "" || player.weaponRangePerk == "Tome"))
         {
            btnRanged.show("Throw",combat.throwElementalAttack,"Attack enemy with range elemental attack.  Damage done is determined by your strength.").icon("A_Ranged");
         }
         if(player.weapon == weapons.MGSWORD && (player.weaponRangePerk == "" || player.weaponRangePerk == "Tome"))
         {
            btnRanged.show("MoonWave",combat.throwElementalAttack,"Attack enemy with wave of moonlight.  Damage done is determined by your intelligence and weapon.").icon("A_Ranged");
         }
         if(player.weapon == weapons.MCLAWS && (player.weaponRangePerk == "" || player.weaponRangePerk == "Tome"))
         {
            btnRanged.show("MoonWave",combat.throwElementalAttack,"Attack enemy with wave of moonlight.  Damage done is determined by your intelligence and weapon.").icon("A_Ranged");
         }
         if(player.weapon is Tidarion && (player.weaponRangePerk == "" || player.weaponRangePerk == "Tome"))
         {
            btnRanged.show("FireBeam",combat.throwElementalAttack,"Attack enemy with a beam of fire.  Damage done is determined by your intelligence and weapon.").icon("A_Ranged");
         }
         btnItems.show("Items",inventory.inventoryMenu,"The inventory allows you to use an item.  Be careful, as this leaves you open to a counterattack when in combat.").icon("I_red potion icon id");
         if(player.isFlying())
         {
            combat.pspecials.buildMenuForFlying(this.physpButtons);
         }
         else
         {
            combat.pspecials.buildMenu(this.physpButtons);
         }
         if(this.physpButtons.length > 0)
         {
            if(player.isInGoblinMech() || player.isInNonGoblinMech())
            {
               btnPSpecials.show("Mech",this.submenuPhySpecials,"Mech special attacks menu.","Mech Specials");
            }
            else
            {
               btnPSpecials.show("P. Specials",this.submenuPhySpecials,"Physical special attack menu.","Physical Specials");
            }
         }
         if(monster.hasStatusEffect(StatusEffects.MaddeningTune) || monster is HellcatKasha)
         {
            btnPSpecials.disable();
         }
         combat.mspecials.buildMenu(this.magspButtons);
         if(this.magspButtons.length > 0)
         {
            btnMSpecials.show("M. Specials",this.submenuMagSpecials,"Mental and supernatural special attack menu.","Magical Specials");
         }
         if(combat.isPlayerSilenced())
         {
            btnMSpecials.disable();
         }
         this.BuildSpellBookMenu(this.spellBookButtons);
         if(this.spellBookButtons.length > 0)
         {
            btnMagic.show("Spells",this.submenuSpells,"Opens your spells menu, where you can cast any spells you have learned.","Spells").icon("A_Magic");
         }
         if(player.hasStatusEffect(StatusEffects.OniRampage) || player.wrath > player.maxSafeWrathSpellcasting())
         {
            btnMagic.disable("You are too angry to think straight. Smash your puny opponents first and think later.\n\n").icon("A_Magic");
         }
         else if(!combat.canUseMagic())
         {
            btnMagic.disable().icon("A_Magic");
         }
         this.BuildSoulskillMenu(this.soulforceButtons);
         if(this.soulforceButtons.length > 0)
         {
            btnSoulskills.show("Soulforce",this.submenuSoulforce,"Soulforce attacks menu.","Soulforce Specials");
         }
         this.buildAbilityMenu(CombatAbilities.ALL_ELEMENTAL_ASPECTS,this.eAspectButtons);
         combat.buildOtherActions(this.otherButtons,this.submenuOther,this.eAspectButtons);
         if(this.otherButtons.length > 0)
         {
            btnOther.show("Other",this.submenuOther,"Combat options and uncategorized actions");
         }
         btnFantasize.show("Fantasize",combat.fantasize,"Fantasize about your opponent in a sexual way.  Its probably a pretty bad idea to do this unless you want to end up getting raped.");
         if(CombatAbility.isKnownForPlayer(CombatAbilities.GoblinLustBomb))
         {
            CombatAbilities.GoblinLustBomb.createButton(monster).copyTo(btnTease);
         }
         else if(player.vehicles == vehicles.HB_MECH)
         {
            btnTease.disable("No way you could make an enemy more aroused by striking a seductive pose and exposing parts of your body while piloting elf mech.");
         }
         else if(monster.lustVuln != 0 && monster.hasStatusEffect(StatusEffects.Stunned) && player.hasPerk(PerkLib.Straddle) && !combat.isEnemyInvisible)
         {
            btnTease.show("Straddle",combat.Straddle,"Go to town on your opponent with devastating teases.").icon("A_Tease");
         }
         else
         {
            CombatAbilities.Tease.createButton(monster).copyTo(btnTease);
         }
         btnWait.show("Wait",combat.wait,"Take no action for this round.  Why would you do this?  This is a terrible idea.");
         if(monster.hasStatusEffect(StatusEffects.CreepingDoom))
         {
            btnRun.show("Struggle",combat.struggleCreepingDoom,"Shake away the pests.");
         }
         else
         {
            btnRun.show("Run",combat.runAway,"Choosing to run will let you try to escape from your enemy. However, it will be hard to escape enemies that are faster than you and if you fail, your enemy will get a free attack.");
         }
         playerBusy = true;
         customMenu = false;
         if(player.hasStatusEffect(StatusEffects.SimplifiedNonPCTurn))
         {
            combat.simplifiedPrePCTurn_smart();
         }
         if(this.isZenniIndependentTurn())
         {
            this.doZenniIndependentTurn();
            if(combat.combatIsOver(false))
            {
               return;
            }
         }
         if(this.isWispTurn())
         {
            this.doWispTurn();
         }
         else if(this.isMummyTurn())
         {
            this.doMummyTurn();
         }
         else if(this.isZombieTurn())
         {
            this.doZombieTurn();
         }
         else if(this.isMatangoTurn())
         {
            this.doMatangoTurn();
         }
         else if(this.isFlyingSwordTurn())
         {
            this.doFlyingSwordTurn();
         }
         else if(this.isCompanionTurn(0))
         {
            this.doCompanionTurn(0);
         }
         else if(this.isCompanionTurn(1))
         {
            this.doCompanionTurn(1);
         }
         else if(this.isCompanionTurn(2))
         {
            this.doCompanionTurn(2);
         }
         else if(this.isCompanionTurn(3))
         {
            this.doCompanionTurn(3);
         }
         else if(this.isMechAITurn())
         {
            this.doMechAITurn();
         }
         else if(this.isSlimeTurn())
         {
            this.doSlimeTurn();
         }
         else if(this.isTamedMonsterTurn())
         {
            this.doTamedMonsterTurn();
         }
         else if(isPlayerBound())
         {
            this.mainMenuWhenBound();
         }
         else if(isPlayerStunned() || isPlayerPowerStunned() || isPlayerFeared())
         {
            customMenu = true;
            menu();
            addButton(0,"Recover",combat.wait);
            if(CombatAbility.isKnownForPlayer(CombatAbilities.ClearMind))
            {
               CombatAbilities.ClearMind.createButton(monster).applyToSlot(1);
            }
            addButton(13,"Surrender(H)",combat.surrenderByHP).hint("Stop defending up to the point enemy would beat you down to minimal HP.");
            addButton(14,"Surrender(L)",combat.surrenderByLust).hint("Fantasize about your opponent in a sexual way so much it would fill up your lust you\'ll end up getting raped.");
         }
         else if(player.hasStatusEffect(StatusEffects.ChanneledAttack))
         {
            customMenu = true;
            this.mainMenuWhenChanneling();
         }
         else if(player.hasStatusEffect(StatusEffects.KnockedBack))
         {
            if(player.ammo <= 0 && (player.weaponRangeName == "flintlock pistol" || player.weaponRangeName == "blunderbuss rifle"))
            {
               btnMelee.show("Reload&Approach",combat.approachAfterKnockback1,"Reload your range weapon while approaching.","Reload and Approach").icon("A_Melee");
            }
            else if(player.ammo > 0 && (player.weaponRangeName == "flintlock pistol" || player.weaponRangeName == "blunderbuss rifle"))
            {
               btnMelee.show("Shoot&Approach",combat.approachAfterKnockback2,"Fire a round at your opponent and approach.","Fire and Approach").icon("A_Melee");
            }
            else
            {
               btnMelee.show("Approach",combat.approachAfterKnockback3,"Close some distance between you and your opponent.").icon("A_Melee");
            }
         }
         else if(monster.hasStatusEffect(StatusEffects.HypnosisNaga) && !monster.hasStatusEffect(StatusEffects.Constricted))
         {
            customMenu = true;
            menu();
            addButton(0,"Heal",combat.HypnosisHeal);
            addButton(1,"Attack",combat.HypnosisAttack);
            addButton(2,"Coil",combat.HypnosisCoil);
            vampireBiteDuringGrapple(3);
            addButton(4,"Maintain",combat.HypnosisMaintain);
            if(player.isRace(Races.APOPHIS))
            {
               addButton(5,"D.Shard",combat.HypnosisDarknessShard);
               addButton(6,"D.Wave",combat.HypnosisDuskWave);
            }
         }
         else if(monster.hasStatusEffect(StatusEffects.HypnosisNaga) && monster.hasStatusEffect(StatusEffects.Constricted))
         {
            customMenu = true;
            menu();
            addButton(0,"Squeeze",SceneLib.desert.nagaScene.nagaSqueeze).hint("Squeeze some HP out of your opponent! Break hypnosis! \n\nFatigue Cost: " + physicalCost(20) + "");
            addButton(1,"Tease",SceneLib.desert.nagaScene.nagaTease).hint("Deals lesser lust damage. Does not break hypnosis.");
            vampireBiteDuringGrappleBreakHypnosis(3);
            addButton(4,"Maintain",combat.HypnosisMaintain);
         }
         else if(monster.hasStatusEffect(StatusEffects.Constricted) && !monster.hasStatusEffect(StatusEffects.HypnosisNaga))
         {
            customMenu = true;
            menu();
            addButton(0,"Squeeze",SceneLib.desert.nagaScene.nagaSqueeze).hint("Squeeze some HP out of your opponent! \n\nFatigue Cost: " + physicalCost(20) + "");
            addButton(1,"Tease",SceneLib.desert.nagaScene.nagaTease);
            vampireBiteDuringGrapple(3);
            addButton(4,"Release",SceneLib.desert.nagaScene.nagaLeggoMyEggo);
         }
         else if(monster.hasStatusEffect(StatusEffects.CancerGrab))
         {
            customMenu = true;
            menu();
            addButton(0,"Guillotine",combat.Guillotine).hint("Crush your foe with your pincer and attempt to break it apart! \n\nFatigue Cost: " + physicalCost(20) + "");
            vampireBiteDuringGrapple(3);
            addButton(4,"Release",combat.CrabLeggoMyEggo);
         }
         else if(monster.hasStatusEffect(StatusEffects.ConstrictedScylla))
         {
            customMenu = true;
            menu();
            addButton(0,"Squeeze",combat.ScyllaSqueeze);
            if(monster.plural)
            {
               button(0).hint("Squeeze your foes with your tentacles attempting to break them apart! \n\nFatigue Cost: " + physicalCost(50) + "");
            }
            else
            {
               button(0).hint("Squeeze your foe with your tentacle attempting to break it apart! \n\nFatigue Cost: " + physicalCost(20) + "");
            }
            addButton(1,"Tease",combat.ScyllaTease).hint("Use a free limb to caress and pleasure your grappled foe.");
            vampireBiteDuringGrapple(3);
            addButton(4,"Release",combat.ScyllaLeggoMyEggo);
         }
         else if(monster.hasStatusEffect(StatusEffects.ConstrictedTongue))
         {
            customMenu = true;
            menu();
            addButton(0,"Constrict",combat.TongueSqueeze).hint("Constrict your opponent with your wrapping. \n\nFatigue Cost: " + physicalCost(30) + "");
            addButton(1,"Tease",combat.TongueTease).hint("Use your tongue to caress and pleasure your grappled foe.");
            addButton(2,"Straddle",combat.Straddle,"Go to town on your opponent with devastating teases.");
            vampireBiteDuringGrapple(3);
            addButton(4,"Release",combat.TongueLeggoMyEggo);
         }
         else if(monster.hasStatusEffect(StatusEffects.ConstrictedWhip))
         {
            customMenu = true;
            menu();
            addButton(0,"Strangulate",combat.WhipStrangulate);
            vampireBiteDuringGrapple(3);
            addButton(4,"Release",combat.WhipLeggoMyEggo);
         }
         else if(monster.hasStatusEffect(StatusEffects.OrcaPlay))
         {
            customMenu = true;
            menu();
            addButton(0,"Juggle",combat.OrcaJuggle).hint("Deal bite damage and send your foe back in the air at the cost of a fairly decent amount of fatigue. Extend the duration of play by 2 rounds up to twice. \n\nFatigue Cost: " + physicalCost(50) + "");
            addButton(1,"Tail wack",combat.OrcaWack).hint("Stun your opponent and smash it back into the air with your tail.\n\nFatigue Cost: " + physicalCost(20) + "");
            addButton(2,"Smash",combat.OrcaSmash).hint("Wack your opponent with your weapon crushing its armor and increasing all further damage dealth by 50% for two rounds.\n\nFatigue Cost: " + physicalCost(20) + "");
            if(player.tailType == !Tail.ORCA)
            {
               button(0).disable("You need a orca tail to use this ability.");
            }
            addButton(3,"Impale",combat.OrcaImpale).hint("End the game by viciously impaling your falling foe on your weapon. \n\nFatigue Cost: " + physicalCost(20) + "");
            addButton(4,"Release",combat.OrcaLeggoMyEggo).hint("Stop playing early and let your prey fall to the ground.");
         }
         else if(monster.hasStatusEffect(StatusEffects.Straddle))
         {
            customMenu = true;
            menu();
            addButton(0,"Tease",combat.StraddleTease).hint("Use a powerful teasing attack");
            vampireBiteDuringGrappleBreakHypnosis(3);
            addButton(4,"Release",combat.straddleLeggoMyEggo).hint("Release your opponent.");
         }
         else if(monster.hasStatusEffect(StatusEffects.ManticorePlug))
         {
            customMenu = true;
            menu();
            addButton(0,"Feed",combat.ManticoreFeed).hint("Milk your victim\'s cock with your powerful tail!");
         }
         else if(monster.hasStatusEffect(StatusEffects.DisplacerPlug))
         {
            customMenu = true;
            menu();
            addButton(0,"Feed",combat.displacerFeedContinue).hint("Milk your victim\'s breast with your tentacles!");
         }
         else if(monster.hasStatusEffect(StatusEffects.SlimeInsert))
         {
            customMenu = true;
            menu();
            addButton(0,"Rape",combat.SlimeRapeFeed).hint("Violate your opponent from the inside!");
            addButton(4,"Release",combat.SlimeRapeStop).hint("Release your opponent.");
         }
         else if(monster.hasStatusEffect(StatusEffects.Swallowed))
         {
            customMenu = true;
            menu();
            addButton(0,"Tease",combat.SwallowTease).hint("Use a powerful teasing attack").icon("A_Tease");
            if(monster.lustVuln != 0 && player.hasPerk(PerkLib.Straddle) && monster.hasStatusEffect(StatusEffects.Stunned))
            {
               addButton(1,"Straddle",combat.Straddle).hint("Change position and initiate a straddling stance").icon("A_Tease");
            }
            addButton(4,"Release",combat.SwallowLeggoMyEggo).hint("Release your opponent.");
         }
         else if(monster.hasStatusEffect(StatusEffects.Dig))
         {
            customMenu = true;
            menu();
            if(monster.statusEffectv1(StatusEffects.Dig) > 0)
            {
               if(player.lowerBody == LowerBody.CANCER)
               {
                  addButton(0,"Grab",combat.CancerGrab).hint("Dig underneath your opponent and attempt to grab it in your pincers");
               }
               if(player.arms.type == Arms.FROSTWYRM)
               {
                  if(!player.hasStatusEffect(StatusEffects.CooldownTremor))
                  {
                     addButton(1,"Tremor",combat.Tremor).hint("Cause seismic activity beneath your foes in an attempt to stun them");
                  }
                  if(player.lowerBody == LowerBody.FROSTWYRM)
                  {
                     addButton(0,"Grab",SceneLib.desert.nagaScene.nagaPlayerConstrict).hint("Surge out of the ground and coil around your opponent!");
                  }
               }
               if(player.lowerBody == LowerBody.SANDWORM)
               {
                  if(!player.hasStatusEffect(StatusEffects.CooldownTremor))
                  {
                     addButton(1,"Tremor",combat.Tremor).hint("Cause seismic activity beneath your foes in an attempt to stun them");
                  }
                  addButton(0,"Swallow",combat.SwallowWhole).hint("Leap out of the ground and attempt to swallow your enemy whole for sticky pleasure time.");
               }
               addButton(4,"Wait",combat.wait);
               if(this.spellBookButtons.length > 0)
               {
                  btnMagic.show("Spells",this.submenuSpells,"Opens your spells menu, where you can cast any spells you have learned.","Spells").icon("A_Magic");
               }
               if(player.hasStatusEffect(StatusEffects.OniRampage))
               {
                  btnMagic.disable("You are too angry to think straight. Smash your puny opponents first and think later.\n\n").icon("A_Magic");
               }
               else if(!combat.canUseMagic())
               {
                  btnMagic.disable().icon("A_Magic");
               }
            }
            addButton(2,"Dig out",combat.DigOut).hint("Dig back out out of the ground.");
            addButton(14,"Escape",combat.runAway).hint("Escape away from the battle through underground tunneling.");
         }
         else if(player.hasStatusEffect(StatusEffects.Sing))
         {
            customMenu = true;
            menu();
            addButton(0,"Arouse",combat.SingArouse).hint("Arouse your opponent with lustful music.");
            if(player.hasStatusEffect(StatusEffects.CooldownSingAria))
            {
               addButtonDisabled(1,"Aria","Still in cooldown.");
            }
            else
            {
               addButton(1,"Aria",combat.SingDevastatingAria).hint("Unleash a devastating wave of sound to deal magic damage.");
            }
            if(player.hasStatusEffect(StatusEffects.CooldownSingCaptivate))
            {
               addButtonDisabled(2,"Captivate","Still in cooldown.");
            }
            else
            {
               addButton(2,"Captivate",combat.SingCaptivate).hint("Captivate your opponent for a round!");
            }
            addButton(3,"Intensify",combat.SingIntensify).hint("Increase the strength of your song!");
            addButton(4,"Wait",combat.wait);
            if(this.spellBookButtons.length > 0)
            {
               btnMagic.show("Spells",this.submenuSpells,"Opens your spells menu, where you can cast any spells you have learned.","Spells").icon("A_Magic");
            }
            if(!player.hasPerk(PerkLib.PrestigeJobBard))
            {
               btnMagic.disable("Spellcasting while singing would be impossible for anyone short of a skilled bard.\n\n").icon("A_Magic");
            }
            else if(player.hasStatusEffect(StatusEffects.OniRampage))
            {
               btnMagic.disable("You are too angry to think straight. Smash your puny opponents first and think later.\n\n").icon("A_Magic");
            }
            else if(!combat.canUseMagic())
            {
               btnMagic.disable().icon("A_Magic");
            }
            addButton(5,"Stop",combat.SingOut).hint("Stop singing and resume fighting normally.");
            if(!recalling)
            {
               addButton(14,"Run",combat.runAway).hint("Escape away from the battle.");
            }
         }
         else if(monster.hasStatusEffect(StatusEffects.GooEngulf))
         {
            customMenu = true;
            menu();
            addButton(0,"Tease",combat.GooTease).hint("Toy with your opponent");
            addButton(4,"Release",combat.GooLeggoMyEggo).hint("Release your opponent.");
         }
         else if(monster.hasStatusEffect(StatusEffects.EmbraceVampire))
         {
            customMenu = true;
            menu();
            vampireBiteDuringGrappleV(0);
            addButton(4,"Release",combat.VampireLeggoMyEggo);
         }
         else if(monster.hasStatusEffect(StatusEffects.TelekineticGrab))
         {
            customMenu = true;
            menu();
            vampireBiteDuringGrappleV(0);
            CombatAbilities.Tease.createButton(monster).copyTo(btnTease);
            btnTease.hint("Attempt to make an enemy more aroused by striking a seductive pose and exposing parts of your body.");
            addButton(4,"Release",combat.TelekineticGrabLeggoMyEggo);
            if(this.magspButtons.length > 0)
            {
               btnMSpecials.show("M. Specials",this.submenuMagSpecials,"Mental and supernatural special attack menu.","Magical Specials");
            }
            if(combat.isPlayerSilenced())
            {
               btnMSpecials.disable();
            }
            if(this.spellBookButtons.length > 0)
            {
               btnMagic.show("Spells",this.submenuSpells,"Opens your spells menu, where you can cast any spells you have learned.","Spells").icon("A_Magic");
            }
            if(player.hasStatusEffect(StatusEffects.OniRampage) || player.wrath > player.maxSafeWrathSpellcasting())
            {
               btnMagic.disable("You are too angry to think straight. Smash your puny opponents first and think later.\n\n").icon("A_Magic");
            }
            else if(!combat.canUseMagic())
            {
               btnMagic.disable().icon("A_Magic");
            }
         }
         else if(monster.hasStatusEffect(StatusEffects.MysticWeb) || monster.hasStatusEffect(StatusEffects.BloodWeb))
         {
            customMenu = true;
            menu();
            addButton(0,"Tease",combat.WebTease).hint("Toy with your opponent");
            addButton(1,"Bite",combat.spiderBiteAttack).hint("Inject your venom.");
            addButton(2,"Release",combat.BreakOutWeb);
            vampireBiteDuringGrapple(3);
            if(this.magspButtons.length > 0)
            {
               btnMSpecials.show("M. Specials",this.submenuMagSpecials,"Mental and supernatural special attack menu.","Magical Specials");
            }
            if(combat.isPlayerSilenced())
            {
               btnMSpecials.disable();
            }
            if(this.spellBookButtons.length > 0)
            {
               btnMagic.show("Spells",this.submenuSpells,"Opens your spells menu, where you can cast any spells you have learned.","Spells").icon("A_Magic");
            }
            if(player.hasStatusEffect(StatusEffects.OniRampage) || player.wrath > player.maxSafeWrathSpellcasting())
            {
               btnMagic.disable("You are too angry to think straight. Smash your puny opponents first and think later.\n\n").icon("A_Magic");
            }
            else if(!combat.canUseMagic())
            {
               btnMagic.disable().icon("A_Magic");
            }
         }
         else if(monster.hasStatusEffect(StatusEffects.Pounce))
         {
            customMenu = true;
            menu();
            if(player.arms.type == Arms.DISPLACER)
            {
               addButton(0,"Ravage",combat.clawsRend).hint("Rend your enemy using your four sets of claws. \n\nFatigue Cost: " + physicalCost(20) + "");
            }
            else
            {
               addButton(0,"Claws",combat.clawsRend).hint("Rend your enemy using your claws. \n\nFatigue Cost: " + physicalCost(20) + "");
            }
            if(monster.lustVuln != 0 && !monster.plural && player.hasPerk(PerkLib.Straddle))
            {
               addButton(1,"Straddle",combat.Straddle).hint("Change position and initiate a straddling stance");
            }
            if(player.hasPerk(PerkLib.PhantomStrike) && player.fatigueLeft() <= combat.physicalCost(40) || !player.hasPerk(PerkLib.PhantomStrike) && player.fatigueLeft() <= combat.physicalCost(20))
            {
               button(0).disable("You are too tired to bite " + monster.a + " [monster name].");
            }
            if(player.rearBody.type == RearBody.DISPLACER_TENTACLES && !monster.hasPerk(PerkLib.EnemyConstructType))
            {
               if(monster.hasStatusEffect(StatusEffects.DisplacerPlug))
               {
                  addButton(1,"Feed",combat.displacerFeedContinue).hint("Feast on your foe breast milk.");
               }
               else
               {
                  addButton(1,"Attach",combat.displacerCombatFeed).hint("Attach you tentacles to start feast on your foe breast milk. \n\nFatigue Cost: " + physicalCost(50) + "");
               }
            }
            vampireBiteDuringGrapple(3);
            addButton(4,"Release",combat.PussyLeggoMyEggo);
         }
         else if(monster.hasStatusEffect(StatusEffects.GrabBear))
         {
            customMenu = true;
            menu();
            addButton(0,"Hug",combat.bearHug).hint("Crush your opponent with a bear hug. \n\nFatigue Cost: " + physicalCost(30) + "");
            vampireBiteDuringGrapple(3);
            addButton(4,"Release",combat.BearLeggoMyEggo);
         }
         else if(monster.hasStatusEffect(StatusEffects.MummyBandage))
         {
            customMenu = true;
            menu();
            addButton(0,"Constrict",combat.mummyConstrict).hint("Constrict your opponent with your wrapping. \n\nFatigue Cost: " + physicalCost(30) + "");
            if(monster.lustVuln != 0 && !monster.plural && player.hasPerk(PerkLib.Straddle))
            {
               addButton(1,"Straddle",combat.Straddle).hint("Change position and initiate a straddling stance");
            }
            vampireBiteDuringGrapple(3);
            addButton(4,"Release",combat.BearLeggoMyEggo);
         }
         else
         {
            playerBusy = false;
         }
         if(player.hasStatusEffect(StatusEffects.CallOutKiha))
         {
            if(!InCollection("Kiha",flags[kFLAGS.PLAYER_COMPANION_0],flags[kFLAGS.PLAYER_COMPANION_1],flags[kFLAGS.PLAYER_COMPANION_2],flags[kFLAGS.PLAYER_COMPANION_3]))
            {
               outputText("You hear a roar of rage from the sky. [Themonster] peers skyward, but even though you can feel your wedding band tugging, Kiha passing overhead, even you can barely see your naked wife as she comes screaming in, fire trailing from her maw. Her massive axe comes down like a guillotine, and [themonster] falls back from the sheer force of the blow. Kiha jumps back, placing herself firmly between you and [themonster].[pg]");
               outputText("“<i>Are you okay?</i>” Kiha gasps, her chest heaving. “<i>I got here as fast as I could...My idiot.</i>”");
               outputText("You assure Kiha that you’re fine now...and that you should focus on the enemy in front of you. You feel nagging doubt, annoyance, and rage flash up from your ring, but Kiha clamps down on her emotions, letting out a low growl.[pg]");
               outputText("“<i>This idiot is mine!</i>” She declares. “<i>MY idiot! You don’t get to hurt them!</i>” You feel affection rise in your chest, and you don’t even know whose emotions they are.[pg]");
               outputText("<b>Kiha will fight beside you!</b>[pg]");
               player.removeStatusEffect(StatusEffects.CallOutKiha);
               nextCompanion = flags[kFLAGS.PLAYER_COMPANION_0] == "" ? kFLAGS.PLAYER_COMPANION_0 : (flags[kFLAGS.PLAYER_COMPANION_1] == "" ? kFLAGS.PLAYER_COMPANION_1 : (flags[kFLAGS.PLAYER_COMPANION_2] == "" ? kFLAGS.PLAYER_COMPANION_2 : kFLAGS.PLAYER_COMPANION_3));
               strKiha = 85;
               meleeAtkKiha = 28;
               if(flags[kFLAGS.KIHA_LVL_UP] >= 1)
               {
                  strKiha += 25 * flags[kFLAGS.KIHA_LVL_UP];
                  meleeAtkKiha += 10 * flags[kFLAGS.KIHA_LVL_UP];
               }
               strKiha *= 1 + 0.2 * player.newGamePlusMod();
               strKiha = Math.round(strKiha);
               meleeAtkKiha += (1 + int(meleeAtkKiha / 5)) * player.newGamePlusMod();
               player.createStatusEffect(StatusEffects.CombatFollowerKiha,strKiha,meleeAtkKiha,0,0);
               flags[nextCompanion] = "Kiha";
            }
            else
            {
               outputText("As you call out, you can feel the heat rising around you. Kiha breathes fire with each exhale, and you can see steam rising from her body. Your dragon-wife is FURIOUS, and you almost feel a little sorry for your foe as Kiha flaps her wings, her axe a blur of motion. You mentally recoil from your ring, as Kiha’s red-hot fury spreads up your arm.[pg]");
               outputText("<b>Kiha’s attacks have grown frenzied.</b> [pg]");
               player.removeStatusEffect(StatusEffects.CallOutKiha);
               player.createOrAddStatusEffect(StatusEffects.FrenziedKiha,1,1);
            }
         }
         if(!playerBusy)
         {
            if(player.hasStatusEffect(StatusEffects.SimplifiedNonPCTurn))
            {
               combat.simplifiedPrePCTurn_stupid();
            }
            flushOutputTextToGUI();
            if(this.isGolemTurn())
            {
               this.doGolemTurn();
            }
            else if(this.isSkeletonsTurn())
            {
               combat.sendSkeletonToFight();
            }
            else if(this.isEpicElementalTurn())
            {
               this.doEpicElementalTurn();
            }
            else if(this.isElementalTurn())
            {
               this.doElementalTurn();
            }
            else if(this.isBloodPuppiesTurn())
            {
               this.doBloodPuppiesTurn();
            }
            else if(!combat.combatIsOver(false))
            {
               monster.postPlayerBusyBtnSpecial(btnSpecial1,btnSpecial2);
               if(player.weaponRange == weaponsrange.GTHRSPE && player.ammo <= 15 || (player.weaponRange == weaponsrange.ATKNIFE || player.weaponRange == weaponsrange.RTKNIFE || player.weaponRange == weaponsrange.STKNIFE || player.weaponRange == weaponsrange.TTKNIFE) && player.ammo <= 10 || (player.weaponRange == weaponsrange.GTHRAXE || player.weaponRange == weaponsrange.O_JAVEL || player.weaponRange == weaponsrange.TRJAVEL) && player.ammo <= 5)
               {
                  btnSpecial3.show("Pick",combat.pickUpThrownWeapons,"Pick up some of the thrown weapons.");
               }
            }
            flushOutputTextToGUI();
         }
         if(customMenu)
         {
            return;
         }
         menu("CombatUI.mainMenu");
         if(!useNewMenu)
         {
            btnMelee.applyToSlot(0);
            btnRanged.applyToSlot(1);
            btnTease.applyToSlot(2);
            btnWait.applyToSlot(3);
            btnItems.applyToSlot(4);
            btnPSpecials.applyToSlot(5);
            btnMSpecials.applyToSlot(6);
            btnMagic.applyToSlot(7);
            btnSoulskills.applyToSlot(8);
            btnOther.applyToSlot(9);
            btnSpecial1.applyToSlot(10);
            btnSpecial2.applyToSlot(11);
            btnSpecial3.applyToSlot(12);
            btnFantasize.applyToSlot(13);
            btnRun.applyToSlot(14);
            return;
         }
         favbd(btnMelee,"Melee Attack");
         favbd(btnRanged,"Ranged Attack");
         favbd(btnTease,"Tease");
         favbd(btnPSpecials,"Physical Specials");
         favbd(btnMSpecials,"Magical Specials");
         favbd(btnSoulskills,"Soulskills");
         favbd(btnMagic,"Magic");
         favbd(btnItems,"Items");
         favbd(btnFantasize,"Fantasize");
         favbd(btnWait,"Wait");
         favbd(btnRun,"Run");
         btnSkillsNew = new ButtonData();
         btnSkillsNew.show("Skills",curry(this.skillsSubmenuNew,btnMelee,btnRanged,btnTease,btnPSpecials,btnMSpecials,btnSoulskills,btnMagic));
         btnOtherNew = new ButtonData();
         this.otherButtons.prepend(btnRun);
         this.otherButtons.prepend(btnFantasize);
         this.otherButtons.prepend(btnWait);
         this.otherButtons.prepend(btnItems);
         text = CoC.instance.currentText;
         bd = new ButtonData("Btn Config",curry(this.modFavCountMenu,function():void
         {
            clearOutput();
            rawOutputText(text);
            mainMenu();
         }),"Configure favourite skills button count");
         this.otherButtons.prepend(bd);
         btnOtherNew.show("Other",this.submenuOther,"Combat options and uncategorized actions");
         i = 0;
         while(i < this.favCount)
         {
            if(this.favSkills[i] != null)
            {
               bd = this.favMap[this.favSkills[i]] as ButtonData;
               if(bd)
               {
                  bd.applyTo(button(i));
               }
               else
               {
                  button(i).show("N/A",curry(this.unfavSlot,i),"The favourited ability \'" + this.favSkills[i] + "\' is not available. Shift-click to unfavourite it.").disable().clickOnDisabled = true;
               }
            }
            else
            {
               button(i).showDisabled("","Shift+click a button with \'*\' to favourite it","Favourite slot " + (i + 1));
            }
            i++;
         }
         i = this.favCount;
         while(i < 10)
         {
            if(this.favLastSkills[i - this.favCount] != null)
            {
               bd = this.favMap[this.favLastSkills[i - this.favCount]] as ButtonData;
               if(bd)
               {
                  bd.applyTo(button(i));
               }
               else
               {
                  button(i).hide();
               }
            }
            else
            {
               button(i).hide();
            }
            i++;
         }
         btnSpecial1.applyToSlot(10);
         btnSpecial2.applyToSlot(11);
         btnSpecial3.applyToSlot(12);
         btnSkillsNew.applyToSlot(13);
         btnOtherNew.applyToSlot(14);
      }
      
      private function unfavSlot(param1:int) : void
      {
         if(shiftKeyDown)
         {
            this.favSkills[param1] = null;
            this.mainMenu();
         }
      }
      
      public function skillsSubmenuNew(param1:ButtonData, param2:ButtonData, param3:ButtonData, param4:ButtonData, param5:ButtonData, param6:ButtonData, param7:ButtonData) : void
      {
         menu();
         param1.applyToSlot(0);
         param2.applyToSlot(1);
         param3.applyToSlot(2);
         param4.applyToSlot(5);
         param5.applyToSlot(6);
         param6.applyToSlot(7);
         param7.applyToSlot(8);
         button(14).show("Back",this.mainMenu);
      }
      
      public function isWispTurn() : Boolean
      {
         return CombatAbilities.WillOfTheWisp.isKnownAndUsable && flags[kFLAGS.WILL_O_THE_WISP] < 2 && flags[kFLAGS.IN_COMBAT_PLAYER_WILL_O_THE_WISP_ATTACKED] != 1 && !player.hasStatusEffect(StatusEffects.DisableMHActing07);
      }
      
      public function doWispTurn() : void
      {
         var doWillOfTheWispAttack:Function = null;
         doWillOfTheWispAttack = function():void
         {
            if(CombatAbilities.WillOfTheWisp.isKnownAndUsable)
            {
               CombatAbilities.WillOfTheWisp.perform();
               flags[kFLAGS.IN_COMBAT_PLAYER_WILL_O_THE_WISP_ATTACKED] = 1;
               if(!player.hasStatusEffect(StatusEffects.SimplifiedNonPCTurn))
               {
                  menu();
                  addButton(0,"Next",combatMenu,false);
               }
            }
         };
         if(flags[kFLAGS.WILL_O_THE_WISP] == 0)
         {
            doWillOfTheWispAttack();
         }
         else
         {
            clearOutput();
            outputText("Would you like your wisp to attack?");
            outputText("\n<b>The wisp can be toggled to attack automatically (Page 3).</b>");
            outputText("\n<b>You can also enable \"Simplified Pre-PC Turn\" in Perk menu to set all your allies\' behavior to automatic and avoid pressing the \'Next\' button every time.</b>\n\n");
            menu();
            addButton(0,"Skip",combat.willothewispskip).hint("You forfeit this attack of the wisp. Would skip to next minion attack/your main turn.");
            addButton(1,"Attack",doWillOfTheWispAttack).hint("The wisp attacks your enemy.");
         }
      }
      
      public function isFlyingSwordTurn() : Boolean
      {
         return player.hasPerk(PerkLib.FirstAttackFlyingSword) && CombatAbilities.FlyingSwordAttack.isKnownAndUsable && flags[kFLAGS.FLYING_SWORD] == 1 && flags[kFLAGS.IN_COMBAT_PLAYER_FLYING_SWORD_ATTACKED] != 1 && !player.hasStatusEffect(StatusEffects.DisableMHActing05);
      }
      
      public function doFlyingSwordTurn() : void
      {
         if(player.hasPerk(PerkLib.FirstAttackFlyingSword) && CombatAbilities.FlyingSwordAttack.isKnownAndUsable)
         {
            CombatAbilities.FlyingSwordAttack.preTurnAttack = true;
            CombatAbilities.FlyingSwordAttack.perform();
            CombatAbilities.FlyingSwordAttack.preTurnAttack = false;
            flags[kFLAGS.IN_COMBAT_PLAYER_FLYING_SWORD_ATTACKED] = 1;
            if(!player.hasStatusEffect(StatusEffects.SimplifiedNonPCTurn))
            {
               menu();
               addButton(0,"Next",combatMenu,false);
            }
         }
      }
      
      public function isMummyTurn() : Boolean
      {
         return CombatAbilities.MummyAttack.isKnownAndUsable && flags[kFLAGS.IN_COMBAT_PLAYER_MUMMY_ZOMBIE_ATTACKED] != 1 && flags[kFLAGS.MUMMY_ZOMBIE_ATTACK] == 1 && !player.hasStatusEffect(StatusEffects.DisableMHActing06);
      }
      
      public function doMummyTurn() : void
      {
         if(CombatAbilities.MummyAttack.isKnownAndUsable)
         {
            CombatAbilities.MummyAttack.perform();
            flags[kFLAGS.IN_COMBAT_PLAYER_MUMMY_ZOMBIE_ATTACKED] = 1;
            if(!player.hasStatusEffect(StatusEffects.SimplifiedNonPCTurn))
            {
               menu();
               addButton(0,"Next",combatMenu,false);
            }
         }
      }
      
      public function isZombieTurn() : Boolean
      {
         return CombatAbilities.ZombieAttack.isKnownAndUsable && flags[kFLAGS.IN_COMBAT_PLAYER_MUMMY_ZOMBIE_ATTACKED] != 1 && flags[kFLAGS.MUMMY_ZOMBIE_ATTACK] == 1 && !player.hasStatusEffect(StatusEffects.DisableMHActing06);
      }
      
      public function doZombieTurn() : void
      {
         if(CombatAbilities.ZombieAttack.isKnownAndUsable)
         {
            CombatAbilities.ZombieAttack.perform();
            flags[kFLAGS.IN_COMBAT_PLAYER_MUMMY_ZOMBIE_ATTACKED] = 1;
            if(!player.hasStatusEffect(StatusEffects.SimplifiedNonPCTurn))
            {
               menu();
               addButton(0,"Next",combatMenu,false);
            }
         }
      }
      
      public function isMatangoTurn() : Boolean
      {
         return CombatAbilities.MatangoAttack.isKnownAndUsable && flags[kFLAGS.IN_COMBAT_PLAYER_MATANGO_ATTACKED] != 1 && flags[kFLAGS.MATANGO_ATTACK] == 1 && !player.hasStatusEffect(StatusEffects.DisableMHActing08);
      }
      
      public function doMatangoTurn() : void
      {
         if(CombatAbilities.MatangoAttack.isKnownAndUsable)
         {
            CombatAbilities.MatangoAttack.perform();
            flags[kFLAGS.IN_COMBAT_PLAYER_MATANGO_ATTACKED] = 1;
            if(!player.hasStatusEffect(StatusEffects.SimplifiedNonPCTurn))
            {
               menu();
               addButton(0,"Next",combatMenu,false);
            }
         }
      }
      
      public function isMechAITurn() : Boolean
      {
         return (player.isInGoblinMech() || player.hasPerk(PerkLib.SelfImprovement)) && (player.hasKeyItem("Improved Artificial Intelligence") >= 0 || player.hasKeyItem("Improved Artificial Intelligence MK2") >= 0 || player.hasKeyItem("Improved Artificial Intelligence MK3") >= 0 || player.hasKeyItem("Improved Artificial Intelligence MK4") >= 0) && (player.hasKeyItem("Auto turret") >= 0 || player.hasKeyItem("Auto turret MK2") >= 0 || player.hasKeyItem("Auto turret MK3") >= 0 || player.hasKeyItem("Auto turret MK4") >= 0 || player.hasKeyItem("Auto turret MK5") >= 0 || player.hasKeyItem("Auto turret MK6") >= 0) && flags[kFLAGS.IN_COMBAT_PLAYER_GOBLIN_MECH_AI_ATTACKED] != 1 && flags[kFLAGS.MECH_AI_ATTACK] == 1 && !player.hasStatusEffect(StatusEffects.DisableMHActing09);
      }
      
      public function doMechAITurn() : void
      {
         combat.shootMechWeaponByAI();
         if(player.hasKeyItem("Improved Artificial Intelligence MK2") >= 0 || player.hasKeyItem("Improved Artificial Intelligence MK3") >= 0 || player.hasKeyItem("Improved Artificial Intelligence MK4") >= 0)
         {
            combat.pspecials.goblinMechAIUseRadomlyItWeaponFunctions();
         }
         if(player.hasKeyItem("Improved Artificial Intelligence MK4") >= 0)
         {
            combat.pspecials.goblinMechAIUseRadomlyItWeaponFunctions();
         }
         flags[kFLAGS.IN_COMBAT_PLAYER_GOBLIN_MECH_AI_ATTACKED] = 1;
         if(!player.hasStatusEffect(StatusEffects.SimplifiedNonPCTurn))
         {
            menu();
            addButton(0,"Next",combatMenu,false);
         }
      }
      
      public function isSlimeTurn() : Boolean
      {
         return flags[kFLAGS.IN_COMBAT_PLAYER_SLIMES_ATTACKED] != 1 && monster.getStatusValue(StatusEffects.SlimeSurround,2) > 0;
      }
      
      public function doSlimeTurn() : void
      {
         if(monster.hasStatusEffect(StatusEffects.SlimeSurround) && monster.getStatusValue(StatusEffects.SlimeSurround,2) > 0)
         {
            combat.pspecials.slimeArmyAttack(true);
            flags[kFLAGS.IN_COMBAT_PLAYER_SLIMES_ATTACKED] = 1;
            if(!player.hasStatusEffect(StatusEffects.SimplifiedNonPCTurn))
            {
               menu();
               addButton(0,"Next",combatMenu,false);
            }
         }
      }
      
      public function isGolemTurn() : Boolean
      {
         return player.hasPerk(PerkLib.FirstAttackGolems) && flags[kFLAGS.GOLEMANCER_PERM_GOLEMS] == 1 && flags[kFLAGS.IN_COMBAT_PLAYER_GOLEM_ATTACKED] != 1 && player.mana >= combat.pspecials.permanentgolemsendcost() && !player.hasStatusEffect(StatusEffects.DisableMHActing04);
      }
      
      public function doGolemTurn() : void
      {
         clearOutput();
         outputText("\n\nWould you like your golems to attack?");
         outputText("\n<b>You can  enable \"Simplified Pre-PC Turn\" in Perk menu to send your golems automatically and avoid pressing the button every time.</b>");
         menu();
         addButton(0,"None",combat.pspecials.notSendAnyGolem).hint("You forfeit potential attack of golem(s). Would skip to next minion attack/your main turn.");
         addButton(1,"Send P.Gol/1",combat.pspecials.sendPermanentGolem,1).hint("Send 1 golem.\n<b>Mana cost of sending 1 permanent golem: " + combat.pspecials.permanentgolemsendcost() + "</b>");
         if(monster.plural)
         {
            if(flags[kFLAGS.PERMANENT_GOLEMS_BAG] >= 3)
            {
               if(player.mana >= combat.pspecials.permanentgolemsendcost() * 3)
               {
                  addButton(6,"Send P.Gol/3",combat.pspecials.sendPermanentGolem,3).hint("Send 3 golems (deals 5x damage).\n<b>Mana cost of sending 3 permanent golems: " + combat.pspecials.permanentgolemsendcost() * 3 + "</b>");
               }
               else
               {
                  addButtonDisabled(6,"Send P.Gol/3","Not enough mana.");
               }
            }
            if(flags[kFLAGS.PERMANENT_GOLEMS_BAG] >= 5)
            {
               if(player.mana >= combat.pspecials.permanentgolemsendcost() * 5)
               {
                  addButton(11,"Send P.Gol/5",combat.pspecials.sendPermanentGolem,5).hint("Send 3 golems (deals 5x damage).\n<b>Mana cost of sending 5 permanent golems: " + combat.pspecials.permanentgolemsendcost() * 5);
               }
               else
               {
                  addButtonDisabled(11,"Send P.Gol/5","Not enough mana.");
               }
            }
         }
         if(flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] > 0)
         {
            if(player.mana >= combat.pspecials.permanentimprovedgolemsendcost())
            {
               addButton(2,"Send I.P.Gol/1",combat.pspecials.sendPermanentImprovedGolem,1).hint("Send 1 improved golem (deals 5x damage).\n<b>Mana cost of sending 1 improved permanent golem: " + combat.pspecials.permanentimprovedgolemsendcost() + "</b>");
            }
            else
            {
               addButtonDisabled(2,"Send I.P.Gol/1","Not enough mana.");
            }
            if(monster.plural)
            {
               if(flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] >= 3)
               {
                  if(player.mana >= combat.pspecials.permanentimprovedgolemsendcost() * 3)
                  {
                     addButton(7,"Send I.P.Gol/3",combat.pspecials.sendPermanentImprovedGolem,3).hint("Send 3 improved golems (deals 5x damage).\n<b>Mana cost of sending 3 improved permanent golems: " + combat.pspecials.permanentimprovedgolemsendcost() * 3 + "</b>");
                  }
                  else
                  {
                     addButtonDisabled(7,"Send I.P.Gol/3","Not enough mana.");
                  }
               }
               if(flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] >= 5)
               {
                  if(player.mana >= combat.pspecials.permanentimprovedgolemsendcost() * 5)
                  {
                     addButton(12,"Send I.P.Gol/5",combat.pspecials.sendPermanentImprovedGolem,5).hint("Send 3 improved golems (deals 5x damage).\n<b>Mana cost of sending 5 improved permanent golems: " + combat.pspecials.permanentimprovedgolemsendcost() * 5 + "</b>");
                  }
                  else
                  {
                     addButtonDisabled(12,"Send I.P.Gol/5","Not enough mana.");
                  }
               }
            }
         }
         if(flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG] > 0)
         {
            if(player.mana >= combat.pspecials.permanentsteelgolemsendcost())
            {
               addButton(3,"Send S.Gol/1",combat.pspecials.sendPermanentSteelGolem,1).hint("Mana cost of sending 1 permanent steel golem: " + combat.pspecials.permanentsteelgolemsendcost());
            }
            else
            {
               addButtonDisabled(3,"Send S.Gol/1","Not enough mana.");
            }
            if(monster.plural)
            {
               if(flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] >= 3)
               {
                  if(player.mana >= combat.pspecials.permanentimprovedgolemsendcost() * 3)
                  {
                     addButton(8,"Send I.P.Gol/3",combat.pspecials.sendPermanentImprovedGolem,3).hint("Send 3 improved golems (deals 5x damage).\n<b>Mana cost of sending 3 improved permanent golems: " + combat.pspecials.permanentimprovedgolemsendcost() * 3 + "</b>");
                  }
                  else
                  {
                     addButtonDisabled(8,"Send I.P.Gol/3","Not enough mana.");
                  }
               }
               if(flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] >= 5)
               {
                  if(player.mana >= combat.pspecials.permanentimprovedgolemsendcost() * 5)
                  {
                     addButton(13,"Send I.P.Gol/5",combat.pspecials.sendPermanentImprovedGolem,5).hint("Send 3 improved golems (deals 5x damage).\n<b>Mana cost of sending 5 improved permanent golems: " + combat.pspecials.permanentimprovedgolemsendcost() * 5 + "</b>");
                  }
                  else
                  {
                     addButtonDisabled(13,"Send I.P.Gol/5","Not enough mana.");
                  }
               }
            }
         }
         if(flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG] > 0)
         {
            if(player.mana >= combat.pspecials.permanentsteelgolemsendcost())
            {
               addButton(4,"Send I.S.Gol/1",combat.pspecials.sendPermanentImprovedSteelGolem,1).hint("Mana cost of sending 1 permanent improved steel golem: " + combat.pspecials.permanentimprovedsteelgolemsendcost());
            }
            else
            {
               addButtonDisabled(4,"Send I.S.Gol/1","Not enough mana.");
            }
            if(monster.plural)
            {
               if(flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG] >= 3)
               {
                  if(player.mana >= combat.pspecials.permanentimprovedgolemsendcost() * 3)
                  {
                     addButton(9,"Send I.P.Gol/3",combat.pspecials.sendPermanentImprovedGolem,3).hint("Send 3 improved golems (deals 5x damage).\n<b>Mana cost of sending 3 improved permanent golems: " + combat.pspecials.permanentimprovedgolemsendcost() * 3 + "</b>");
                  }
                  else
                  {
                     addButtonDisabled(9,"Send I.P.Gol/3","Not enough mana.");
                  }
               }
               if(flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG] >= 5)
               {
                  if(player.mana >= combat.pspecials.permanentimprovedgolemsendcost() * 5)
                  {
                     addButton(14,"Send I.P.Gol/5",combat.pspecials.sendPermanentImprovedGolem,5).hint("Send 3 improved golems (deals 5x damage).\n<b>Mana cost of sending 5 improved permanent golems: " + combat.pspecials.permanentimprovedgolemsendcost() * 5 + "</b>");
                  }
                  else
                  {
                     addButtonDisabled(14,"Send I.P.Gol/5","Not enough mana.");
                  }
               }
            }
         }
      }
      
      public function isSkeletonsTurn() : Boolean
      {
         return player.hasPerk(PerkLib.FirstAttackSkeletons) && (player.perkv2(PerkLib.JobHaruspex) > 0 || player.perkv1(PerkLib.BoneyBow) > 0 || player.perkv1(PerkLib.BoneyWand) > 0 || player.perkv1(PerkLib.BoneGiants) > 0 || player.perkv1(PerkLib.BoneBallistaSkelies) > 0 || player.perkv1(PerkLib.GigachadSkeletalMages) > 0) && flags[kFLAGS.NECROMANCER_SKELETONS] == 1 && flags[kFLAGS.IN_COMBAT_PLAYER_SKELETONS_ATTACKED] != 1 && !player.hasStatusEffect(StatusEffects.DisableMHActing03);
      }
      
      public function isEpicElementalTurn() : Boolean
      {
         return player.hasPerk(PerkLib.FirstAttackElementalsSu) && player.statusEffectv2(StatusEffects.SummonedElementals) > 0 && (flags[kFLAGS.ELEMENTAL_CONJUER_SUMMONS] == 3 || flags[kFLAGS.ELEMENTAL_CONJUER_SUMMONS] == 4) && flags[kFLAGS.ATTACKING_ELEMENTAL_TYPE] != 0 && flags[kFLAGS.IN_COMBAT_PLAYER_EPIC_ELEMENTAL_ATTACKED] != 1 && !player.hasStatusEffect(StatusEffects.DisableMHActing01);
      }
      
      public function doEpicElementalTurn() : void
      {
         clearOutput();
         outputText("\n\nWould you like your <b>epic</b> elementals to attack?");
         outputText("\n<b>You can  enable \"Simplified Pre-PC Turn\" in Perk menu to change their behavior to automatic and avoid pressing the button every time.</b>");
         menu();
         addButton(0,"None",combat.baseelementalattacks,Combat.NONE_E).hint("You forfeit potential attack of epic elemental. Would skip to next minion attack/your main turn.");
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsAirE))
         {
            if(player.hasPerk(PerkLib.ElementalBody) && player.perkv1(PerkLib.ElementalBody) == 1)
            {
               addButtonDisabled(1,"Air(E)","You can\'t command this elemental to attack (independently of you) when you\'re currently fused with it.");
            }
            else
            {
               addButton(1,"Air(E)",combat.baseelementalattacks,Combat.AIR_E,true);
            }
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsEarthE))
         {
            if(player.hasPerk(PerkLib.ElementalBody) && player.perkv1(PerkLib.ElementalBody) == 2)
            {
               addButtonDisabled(2,"Earth(E)","You can\'t command this elemental to attack (independently of you) when you\'re currently fused with it.");
            }
            else
            {
               addButton(2,"Earth(E)",combat.baseelementalattacks,Combat.EARTH_E,true);
            }
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsFireE))
         {
            if(player.hasPerk(PerkLib.ElementalBody) && player.perkv1(PerkLib.ElementalBody) == 3)
            {
               addButtonDisabled(3,"Fire(E)","You can\'t command this elemental to attack (independently of you) when you\'re currently fused with it.");
            }
            else
            {
               addButton(3,"Fire(E)",combat.baseelementalattacks,Combat.FIRE_E,true);
            }
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsWaterE))
         {
            if(player.hasPerk(PerkLib.ElementalBody) && player.perkv1(PerkLib.ElementalBody) == 4)
            {
               addButtonDisabled(4,"Water(E)","You can\'t command this elemental to attack (independently of you) when you\'re currently fused with it.");
            }
            else
            {
               addButton(4,"Water(E)",combat.baseelementalattacks,Combat.WATER_E,true);
            }
         }
      }
      
      public function isElementalTurn() : Boolean
      {
         return player.hasPerk(PerkLib.FirstAttackElementals) && player.statusEffectv1(StatusEffects.SummonedElementals) > 0 && (flags[kFLAGS.ELEMENTAL_CONJUER_SUMMONS] == 3 || flags[kFLAGS.ELEMENTAL_CONJUER_SUMMONS] == 4) && flags[kFLAGS.ATTACKING_EPIC_ELEMENTAL_TYPE] != 30 && flags[kFLAGS.IN_COMBAT_PLAYER_ELEMENTAL_ATTACKED] != 1 && !player.hasStatusEffect(StatusEffects.DisableMHActing02);
      }
      
      public function doElementalTurn() : void
      {
         clearOutput();
         outputText("\n\nWould you like your elementals to attack?");
         outputText("\n<b>You can  enable \"Simplified Pre-PC Turn\" in Perk menu to change their behavior to automatic and avoid pressing the button every time.</b>");
         menu();
         addButton(0,"None",combat.baseelementalattacks,Combat.NONE).hint("You forfeit potential attack of normal elemental. Would skip to next minion attack/your main turn.");
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsAir))
         {
            addButton(1,"Air",combat.baseelementalattacks,Combat.AIR);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsEarth))
         {
            addButton(2,"Earth",combat.baseelementalattacks,Combat.EARTH);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsFire))
         {
            addButton(3,"Fire",combat.baseelementalattacks,Combat.FIRE);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsWater))
         {
            addButton(4,"Water",combat.baseelementalattacks,Combat.WATER);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsEther))
         {
            addButton(5,"Ether",combat.baseelementalattacks,Combat.ETHER);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsWood))
         {
            addButton(6,"Wood",combat.baseelementalattacks,Combat.WOOD);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsMetal))
         {
            addButton(7,"Metal",combat.baseelementalattacks,Combat.METAL);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsIce))
         {
            addButton(8,"Ice",combat.baseelementalattacks,Combat.ICE);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsLightning))
         {
            addButton(9,"Lightning",combat.baseelementalattacks,Combat.LIGHTNING);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsDarkness))
         {
            addButton(10,"Darkness",combat.baseelementalattacks,Combat.DARKNESS);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsPoison))
         {
            addButton(11,"Poison",combat.baseelementalattacks,Combat.POISON);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsPurity))
         {
            addButton(12,"Purity",combat.baseelementalattacks,Combat.PURITY);
         }
         if(player.hasStatusEffect(StatusEffects.SummonedElementalsCorruption))
         {
            addButton(13,"Corruption",combat.baseelementalattacks,Combat.CORRUPTION);
         }
      }
      
      public function isBloodPuppiesTurn() : Boolean
      {
         return player.hasPerk(PerkLib.MyBloodForBloodPuppies) && flags[kFLAGS.IN_COMBAT_PLAYER_BLOOD_PUPPIES_ATTACKED] != 1 && flags[kFLAGS.BLOOD_PUPPY_SUMMONS] != 0 && !player.hasStatusEffect(StatusEffects.DisableMHActing00);
      }
      
      public function doBloodPuppiesTurn() : void
      {
         var confirmFunction:Function;
         clearOutput();
         outputText("\n\nWould you like your blood puppies to attack?");
         outputText("\n<b>You can enable \"Simplified Pre-PC Turn\" in Perk menu to change their behavior to automatic and avoid pressing the button every time.</b>");
         menu();
         confirmFunction = function(param1:Function):void
         {
            clearOutput();
            param1();
            menu();
            addButton(0,"Next",combatMenu,false);
         };
         addButton(0,"None",combat.notAttackWithBloodPuppies).hint("You forfeit potential attack of your blood puppies. Would skip to next minion attack/your main turn.");
         addButton(1,"Blood Swipe",confirmFunction,CombatAbilities.BPBloodSwipe.perform).disableIf(!CombatAbilities.BPBloodSwipe.isKnownAndUsable);
         addButton(2,"Blood Dewdrops",confirmFunction,CombatAbilities.BPBloodDewdrops.perform).disableIf(!CombatAbilities.BPBloodDewdrops.isKnownAndUsable);
         addButton(3,"Heart Seeker",confirmFunction,CombatAbilities.BPHeartSeeker.perform).disableIf(!CombatAbilities.BPHeartSeeker.isKnownAndUsable);
      }
      
      public function isTamedMonsterTurn() : Boolean
      {
         return player.hasPerk(PerkLib.FirstAttackTamedMonsters) && SceneLib.campMakeWinions.playerAlreadyHaveAnyTamedMonster() && flags[kFLAGS.IN_COMBAT_PLAYER_TAMED_MONSTER_ATTACKED] != 1 && flags[kFLAGS.TAMED_MONSTER_ATTACK] == 1 && !player.hasStatusEffect(StatusEffects.DisableMHActing10);
      }
      
      public function doTamedMonsterTurn() : void
      {
         if(SceneLib.campMakeWinions.playerAlreadyHaveAnyTamedMonster())
         {
            combat.comtamed.tamedMonstersFirstAttack();
            flags[kFLAGS.IN_COMBAT_PLAYER_TAMED_MONSTER_ATTACKED] = 1;
            if(!player.hasStatusEffect(StatusEffects.SimplifiedNonPCTurn))
            {
               menu();
               addButton(0,"Next",combatMenu,false);
            }
         }
      }
      
      private function isZenniIndependentTurn() : Boolean
      {
         return flags[kFLAGS.ZENNI_TURN_ACTED] == 0 && !(monster is ZenniBoss) && monster.HP > monster.minHP() && SceneLib.zenniScene.familyCompanionAlive();
      }
      
      private function doZenniIndependentTurn() : void
      {
         flags[kFLAGS.ZENNI_TURN_ACTED] = 1;
         var companionName:String = SceneLib.zenniScene.activeFamilyCompanionName();
         if(!monster.preCompanionSeal(companionName))
         {
            return;
         }
         SceneLib.zenniScene.beginFamilyCompanionTurn();
         combat.comfoll.zenniCombatActions();
         monster.postCompanionAction();
      }
      
      public function isCompanionTurn(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = player.hasStatusEffect(StatusEffects.MinoKing) && player.statusEffectv1(StatusEffects.MinoKing) == param1 || monster.hasStatusEffect(StatusEffects.PastPresent);
         switch(param1)
         {
            case 0:
               _loc2_ = flags[kFLAGS.PLAYER_COMPANION_0] != "";
               _loc3_ = Boolean(flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_0_ACTION]);
               break;
            case 1:
               _loc2_ = flags[kFLAGS.PLAYER_COMPANION_1] != "";
               _loc3_ = Boolean(flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION]);
               break;
            case 2:
               _loc2_ = flags[kFLAGS.PLAYER_COMPANION_2] != "";
               _loc3_ = Boolean(flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION]);
               break;
            case 3:
               _loc2_ = flags[kFLAGS.PLAYER_COMPANION_3] != "";
               _loc3_ = Boolean(flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION]);
         }
         return _loc2_ && !_loc3_ && !_loc4_;
      }
      
      public function doCompanionTurn(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:String = param1 == 0 ? flags[kFLAGS.PLAYER_COMPANION_0] : (param1 == 1 ? flags[kFLAGS.PLAYER_COMPANION_1] : (param1 == 2 ? flags[kFLAGS.PLAYER_COMPANION_2] : flags[kFLAGS.PLAYER_COMPANION_3]));
         if(!monster.preCompanionSeal(_loc3_))
         {
            return;
         }
         var _loc4_:Function = _loc3_ == "Alvina" ? combat.comfoll.alvinaCombatActions : (_loc3_ == "Amily" ? combat.comfoll.amilyCombatActions : (_loc3_ == "Aurora" ? combat.comfoll.auroraCombatActions : (_loc3_ == "Ayane" ? combat.comfoll.ayaneCombatActions : (_loc3_ == "Diana" ? combat.comfoll.dianaCombatActions : (_loc3_ == "Diva" ? combat.comfoll.divaCombatActions : (_loc3_ == "Ecihtel" ? combat.comfoll.ecihtelCombatActions : (_loc3_ == "Etna" ? combat.comfoll.etnaCombatActions : (_loc3_ == "Excellia" ? combat.comfoll.excelliaCombatActions : (_loc3_ == "Galia" ? combat.comfoll.galiaCombatActions : (_loc3_ == "" + flags[kFLAGS.GHOULISH_VAMPIRE_SERVANT_NAME] + "" ? combat.comfoll.ghoulishVampServCombatActions : (_loc3_ == "Kiha" ? combat.comfoll.kihaCombatActions : (_loc3_ == "Midoka" ? combat.comfoll.midokaCombatActions : (_loc3_ == "Mitzi" ? combat.comfoll.mitziCombatActions : (_loc3_ == "Nadia" ? combat.comfoll.nadiaCombatActions : (_loc3_ == "Neisa" ? combat.comfoll.neisaCombatActions : (_loc3_ == "Siegweird" ? combat
         .comfoll.siegweirdCombatActions : (_loc3_ == "Stella" ? combat.comfoll.stellaCombatActions : (_loc3_ == "Sythril" ? combat.comfoll.sythrilCombatActions : (_loc3_ == "Tyrantia" ? combat.comfoll.tyrantiaCombatActions : (_loc3_ == "Zenji" ? combat.comfoll.zenjiCombatActions : null))))))))))))))))))));
         if(param2)
         {
            clearOutput();
            outputText("Your follower attacks...");
            outputText("\n<b>You can  enable \"Simplified Pre-PC Turn\" in Perk menu to avoid pressing the \'Next\' button every time.</b>\n\n");
         }
         if(_loc4_ == null)
         {
            CoC_Settings.error("Illegal companion " + param1 + ": " + _loc3_);
         }
         _loc4_();
         if(player.hasPerk(PerkLib.MotivationSu))
         {
            _loc4_();
         }
         if(player.hasPerk(PerkLib.MotivationSu) && player.hasPerk(PerkLib.VocalTactician))
         {
            _loc4_();
         }
         if(player.hasPerk(PerkLib.DrillSergeant))
         {
            _loc4_();
         }
         if(param2)
         {
            menu();
            addButton(0,"Next",combatMenu,false);
         }
         monster.postCompanionAction();
      }
      
      private function BuildSpellBookMenu(param1:ButtonDataList) : void
      {
         var _loc2_:ButtonData = null;
         if(player.hasPerk(PerkLib.JobSorcerer))
         {
            _loc2_ = param1.add("M.Bolt",combat.magic.spellMagicBolt);
            if(player.hasPerk(PerkLib.StaffChanneling) && (player.weapon.isWandType() || player.weaponOff.isWandType() || player.weapon.isStaffType() || player.weaponOff.isStaffType()))
            {
               _loc2_.hint("Attempt to attack the enemy with magic bolt from your [weapon].  Damage done is determined by your intelligence, wisdom and weapon.","Magic Bolt");
            }
            else
            {
               _loc2_.hint("Attempt to attack the enemy with magic bolt.  Damage done is determined by your intelligence and wisdom.","Magic Bolt");
            }
            if(player.mana < spellCost(30))
            {
               _loc2_.disable("Your mana is too low to cast this spell.");
            }
            else if(monster.hasStatusEffect(StatusEffects.Dig))
            {
               _loc2_.disable("You can only use buff magic while underground.");
            }
            else if(player.hasStatusEffect(StatusEffects.MonsterDig))
            {
               _loc2_.disable("You cannot use offensive spell against an opponent you cannot see or target.");
            }
            favbd(_loc2_,"Magic Bolt");
            if(player.hasPerk(PerkLib.MagesWrath))
            {
               _loc2_ = param1.add("M.Bolt(Ex)",combat.magic.spellEdgyMagicBolt);
               if(player.hasPerk(PerkLib.StaffChanneling) && (player.weapon.isWandType() || player.weaponOff.isWandType() || player.weapon.isStaffType() || player.weaponOff.isStaffType()))
               {
                  _loc2_.hint("Attempt to attack the enemy with wrath-empowered magic bolt from your [weapon].  Damage done is determined by your intelligence, wisdom and weapon.","Wrath-Empowered Magic Bolt");
               }
               else
               {
                  _loc2_.hint("Attempt to attack the enemy with wrath-empowered magic bolt.  Damage done is determined by your intelligence and wisdom.","Wrath-Empowered Magic Bolt");
               }
               if(player.mana < spellCost(60))
               {
                  _loc2_.disable("Your mana is too low to cast this spell.");
               }
               else if(player.wrath < 100)
               {
                  _loc2_.disable("Your wrath is too low to cast this spell.");
               }
               else if(monster.hasStatusEffect(StatusEffects.Dig))
               {
                  _loc2_.disable("You can only use buff magic while underground.");
               }
               else if(player.hasStatusEffect(StatusEffects.MonsterDig))
               {
                  _loc2_.disable("You cannot use offensive spell against an opponent you cannot see or target.");
               }
               favbd(_loc2_,"Magic Bolt Ex");
            }
         }
         if(player.hasPerk(PerkLib.ElementalBolt))
         {
            _loc2_ = param1.add("E.Bolt",combat.magic.spellElementalBolt);
            if(player.hasPerk(PerkLib.StaffChanneling) && (player.weapon.isWandType() || player.weaponOff.isWandType() || player.weapon.isStaffType() || player.weaponOff.isStaffType()))
            {
               _loc2_.hint("Attempt to attack the enemy with elemental bolt from your [weapon].  Damage done is determined by your intelligence, wisdom and weapon.","Elemental Bolt");
            }
            else
            {
               _loc2_.hint("Attempt to attack the enemy with elemental bolt.  Damage done is determined by your intelligence and wisdom.","Elemental Bolt");
            }
            if(player.mana < spellCost(30))
            {
               _loc2_.disable("Your mana is too low to cast this spell.");
            }
            else if(monster.hasStatusEffect(StatusEffects.Dig))
            {
               _loc2_.disable("You can only use buff magic while underground.");
            }
            else if(player.hasStatusEffect(StatusEffects.MonsterDig))
            {
               _loc2_.disable("You cannot use offensive spell against an opponent you cannot see or target.");
            }
            favbd(_loc2_,"Elemental Bolt");
            if(player.hasPerk(PerkLib.MagesWrath))
            {
               _loc2_ = param1.add("E.Bolt(Ex)",combat.magic.spellEdgyElementalBolt);
               if(player.hasPerk(PerkLib.StaffChanneling) && (player.weapon.isWandType() || player.weaponOff.isWandType() || player.weapon.isStaffType() || player.weaponOff.isStaffType()))
               {
                  _loc2_.hint("Attempt to attack the enemy with wrath-empowered elemental bolt from your [weapon].  Damage done is determined by your intelligence, wisdom and weapon.","Wrath-Empowered Elemental Bolt");
               }
               else
               {
                  _loc2_.hint("Attempt to attack the enemy with wrath-empowered elemental bolt.  Damage done is determined by your intelligence and wisdom.","Wrath-Empowered Elemental Bolt");
               }
               if(player.mana < spellCost(60))
               {
                  _loc2_.disable("Your mana is too low to cast this spell.");
               }
               else if(player.wrath < 100)
               {
                  _loc2_.disable("Your wrath is too low to cast this spell.");
               }
               else if(monster.hasStatusEffect(StatusEffects.Dig))
               {
                  _loc2_.disable("You can only use buff magic while underground.");
               }
               else if(player.hasStatusEffect(StatusEffects.MonsterDig))
               {
                  _loc2_.disable("You cannot use offensive spell against an opponent you cannot see or target.");
               }
               favbd(_loc2_,"Elemental Bolt Ex");
            }
         }
         if(player.hasStatusEffect(StatusEffects.GreenCovenant))
         {
            _loc2_ = param1.add("G.Coven(off)",combat.magic.spellGreenCovenantOff).hint("Ends Green Covenant effect.");
            favbd(_loc2_,"Green Covenant");
         }
         this.buildAbilityMenu(CombatAbilities.ALL_WHITE_SPELLS,this.whiteSpellButtons);
         this.buildAbilityMenu(CombatAbilities.ALL_BLACK_SPELLS,this.blackSpellButtons);
         this.buildAbilityMenu(CombatAbilities.ALL_GREY_SPELLS,this.greySpellButtons);
         this.buildAbilityMenu(CombatAbilities.ALL_HEX_SPELLS,this.hexSpellButtons);
         this.buildAbilityMenu(CombatAbilities.ALL_DIVINE_SPELLS,this.divineSpellButtons);
         this.buildAbilityMenu(CombatAbilities.ALL_NECRO_SPELLS,this.necroSpellButtons);
         this.buildAbilityMenu(CombatAbilities.ALL_BLOOD_SPELLS,this.bloodSpellButtons);
         this.buildAbilityMenu(CombatAbilities.ALL_GREEN_SPELLS,this.greenSpellButtons);
         if(this.whiteSpellButtons.length > 0)
         {
            _loc2_ = param1.add("White Spells",curry(submenu,this.whiteSpellButtons,this.submenuSpells,0,false)).hint("Open your White magic book");
            favbd(_loc2_,"White Spells");
         }
         if(this.blackSpellButtons.length > 0)
         {
            _loc2_ = param1.add("Black Spells",curry(submenu,this.blackSpellButtons,this.submenuSpells,0,false)).hint("Open your Black magic book");
            favbd(_loc2_,"Black Spells");
         }
         if((player.hasPerk(PerkLib.GreyMagic) || player.hasPerk(PerkLib.PrestigeJobGreySage)) && this.greySpellButtons.length > 0)
         {
            _loc2_ = param1.add("Grey Spells",curry(submenu,this.greySpellButtons,this.submenuSpells,0,false)).hint("Open your Grey magic book");
            favbd(_loc2_,"Grey Spells");
         }
         if((player.hasPerk(PerkLib.HexKnowledge) || player.hasPerk(PerkLib.PrestigeJobGreySage)) && this.hexSpellButtons.length > 0)
         {
            _loc2_ = param1.add("Hexes",curry(submenu,this.hexSpellButtons,this.submenuSpells,0,false)).hint("Open your Hex grimoire");
            favbd(_loc2_,"Hex Spells");
         }
         if((player.hasPerk(PerkLib.DivineKnowledge) || player.hasPerk(PerkLib.PrestigeJobGreySage)) && this.divineSpellButtons.length > 0)
         {
            _loc2_ = param1.add("Divine",curry(submenu,this.divineSpellButtons,this.submenuSpells,0,false)).hint("Open your Divine tome");
            favbd(_loc2_,"Divine Spells");
         }
         if((player.hasPerk(PerkLib.PrestigeJobNecromancer) || player.hasPerk(PerkLib.PrestigeJobGreySage)) && this.necroSpellButtons.length > 0)
         {
            _loc2_ = param1.add("Necro Spells",curry(submenu,this.necroSpellButtons,this.submenuSpells,0,false)).hint("Open your Necromicon");
            favbd(_loc2_,"Necro Spells");
         }
         if((player.hasPerk(PerkLib.HiddenJobBloodDemon) || player.hasPerk(PerkLib.PrestigeJobGreySage)) && this.bloodSpellButtons.length > 0)
         {
            _loc2_ = param1.add("Blood Spells",curry(submenu,this.bloodSpellButtons,this.submenuSpells,0,false)).hint("Open your Blood grimoire");
            favbd(_loc2_,"Blood Spells");
         }
         if(this.greenSpellButtons.length > 0)
         {
            _loc2_ = param1.add("Green Spells",curry(submenu,this.greenSpellButtons,this.submenuSpells,0,false)).hint("Open your Green magic book");
            favbd(_loc2_,"Green Spells");
         }
      }
      
      private function BuildSoulskillMenu(param1:ButtonDataList) : void
      {
         var _loc2_:ButtonData = null;
         if(player.hasPerk(PerkLib.SwordIntentAura))
         {
            if(player.statStore.hasBuff("SwordIntentAura"))
            {
               param1.add("SwordIntentAD",combat.deactivateSwordIntentAura).hint("Disperse sword intent aura.");
            }
            else
            {
               _loc2_ = param1.add("SwordIntentAA",combat.activateSwordIntentAura,"Coat your weapons with sword intent aura. (It would drain soulforce and fatigue until dispersed)\n");
               _loc2_.requireSoulforce(10 * soulskillCost() * soulskillcostmulti());
               _loc2_.requireFatigue(10);
            }
         }
         this.buildAbilityMenu(CombatAbilities.ALL_SOULSKILLS,this.soulforceButtons);
      }
      
      private function buildAbilityMenu(param1:Array, param2:ButtonDataList) : void
      {
         var _loc3_:CombatAbility = null;
         var _loc4_:ButtonData = null;
         for each(_loc3_ in param1)
         {
            if(CombatAbility.isKnownForPlayer(_loc3_))
            {
               _loc4_ = _loc3_.createButton(monster);
               param2.append(_loc4_);
               favbd(_loc4_,_loc3_.name);
            }
         }
      }
      
      internal function mainMenuWhenBound() : void
      {
         var _loc3_:int = 0;
         var _loc4_:Boolean = false;
         menu();
         var _loc1_:ButtonData = new ButtonData("Struggle",combat.struggle);
         var _loc2_:ButtonData = new ButtonData("Wait",combat.wait);
         if(player.hasPerk(PerkLib.Spectre) && player.hasPerk(PerkLib.Incorporeality))
         {
            if(player.hasStatusEffect(StatusEffects.CooldownPossess))
            {
               addButtonDisabled(3,"Possess","<b>You need more time before you can use Possess again.</b>");
            }
            else
            {
               addButton(3,"Possess",combat.mspecials.possess2);
            }
         }
         if(player.hasStatusEffect(StatusEffects.UBERWEB))
         {
            addButton(6,"M. Special",this.submenuMagSpecials);
         }
         addButton(13,"Surrender(H)",combat.surrenderByHP).hint("Stop defending up to the point enemy would beat you down to minimal HP.");
         addButton(14,"Surrender(L)",combat.surrenderByLust).hint("Fantasize about your opponent in a sexual way so much it would fill up your lust you\'ll end up getting raped.");
         monster.changeBtnWhenBound(_loc1_,_loc2_);
         if(player.hasStatusEffect(StatusEffects.LethicesRapeTentacles) && player.statusEffectv3(StatusEffects.LethicesRapeTentacles) == 1)
         {
            outputText("\n<b>Lethice\'s tentacles have a firm grip of your limbs!</b>");
            addButton(0,"Struggle",(monster as Lethice).grappleStruggle);
            addButton(1,"Wait",(monster as Lethice).grappleWait);
            _loc3_ = player.maxLust() * 0.75;
            if(player.hasPerk(PerkLib.Enlightened) && player.cor < 10 + player.corruptionTolerance)
            {
               _loc3_ += player.maxLust() * 0.1;
            }
            if(player.hasPerk(PerkLib.FocusedMind) && !player.hasPerk(PerkLib.GreyMage))
            {
               _loc3_ += player.maxLust() * 0.1;
            }
            if(player.hasPerk(PerkLib.GreyMage))
            {
               _loc3_ = player.maxLust() - 45;
            }
            if(player.hasPerk(PerkLib.GreyMage) && player.hasPerk(PerkLib.Enlightened) && player.cor < 10 + player.corruptionTolerance)
            {
               _loc3_ = player.maxLust() - 15;
            }
            _loc4_ = !player.hasPerk(PerkLib.BloodMage) && player.mana >= 30;
            if(player.lust < _loc3_ && player.hasStatusEffect(StatusEffects.KnowsWhitefire) && _loc4_)
            {
               addButton(2,"Dispell",(monster as Lethice).dispellRapetacles);
            }
         }
         _loc1_.applyToSlot(0);
         _loc1_.applyToSlot(1);
      }
      
      internal function mainMenuWhenChanneling() : void
      {
         menu();
         var _loc1_:StatusEffectClass = player.statusEffectByType(StatusEffects.ChanneledAttack);
         var _loc2_:StatusEffectClass = player.statusEffectByType(StatusEffects.ChanneledAttackType);
         var _loc3_:CoCButton = button(0);
         var _loc4_:CoCButton = button(1);
         _loc4_.show("Stop",combat.stopChanneledSpecial,"Stop channeling.");
         if(Boolean(_loc1_) && _loc1_.value1 >= 1)
         {
            if(!isPlayerBound() && !isPlayerSilenced() && !isPlayerStunned() && !isPlayerFeared())
            {
               switch(_loc2_.value1)
               {
                  case 1:
                     _loc3_.show("Continue",combat.mspecials.singCompellingAria,"Continue singing.");
                     break;
                  case 2:
                     _loc3_.show("Continue",combat.mspecials.startOniRampage,"Continue starting rampage.");
                     break;
                  case 3:
                     _loc3_.show("Continue",combat.mspecials.OrgasmicLightningStrike,"Continue masturbating.");
                     break;
                  case 4:
                     _loc3_.show("Continue",combat.mspecials.quadElementDragonBreath,"Continue gathering elemental energy.");
                     break;
                  case 5:
                     _loc3_.show("Continue",CombatAbilities.PolarMidnight.buttonCallback,"Continue casting Polar Midnight spell.");
                     break;
                  case 6:
                     _loc3_.show("Continue",CombatAbilities.MeteorShower.buttonCallback,"Continue casting Meteor Shower spell.");
                     break;
                  case 7:
                     _loc3_.show("Continue",combat.pspecials.buzzingTone,"Continue buzzing.");
                     break;
                  case 8:
                     _loc3_.show("Continue",combat.mspecials.arigeanChargedShot,"Continue gathering energy.");
                     break;
                  case 9:
                     _loc3_.show("Continue",combat.mspecials.CeroHollow,"Continue gathering energy.");
                     break;
                  case 10:
                     _loc3_.show("Continue",combat.pspecials.makeLeap,"Continue leap.");
               }
            }
         }
      }
      
      internal function submenuMagSpecials() : void
      {
         if(inCombat && player.hasStatusEffect(StatusEffects.Sealed) && (player.statusEffectv2(StatusEffects.Sealed) == 6 || player.statusEffectv2(StatusEffects.Sealed) == 10))
         {
            clearOutput();
            if(player.statusEffectv2(StatusEffects.Sealed) == 6)
            {
               outputText("You try to ready a special ability, but wind up stumbling dizzily instead.  <b>Your ability to use magical special attacks was sealed, and now you\'ve wasted a chance to attack!</b>\n\n");
            }
            if(player.statusEffectv2(StatusEffects.Sealed) == 10)
            {
               outputText("You try to use a magical ability but you are currently silenced by the alraune vines!\n\n");
            }
            enemyAI();
            return;
         }
         if(inCombat && player.hasStatusEffect(StatusEffects.Blackout))
         {
            clearOutput();
            outputText("You try to ready a special attack, but you can\'t.  <b>Your ability to use magical special attacks was interrupted due to Blackout, and now you\'ve wasted a chance to attack!</b>\n\n");
            enemyAI();
            return;
         }
         submenu(this.magspButtons,this.mainMenu);
      }
      
      internal function submenuPhySpecials() : void
      {
         if(inCombat && player.hasStatusEffect(StatusEffects.Sealed) && player.statusEffectv2(StatusEffects.Sealed) == 5)
         {
            clearOutput();
            outputText("You try to ready a special attack, but wind up stumbling dizzily instead.  <b>Your ability to use physical special attacks was sealed, and now you\'ve wasted a chance to attack!</b>\n\n");
            enemyAI();
            return;
         }
         if(inCombat && player.hasStatusEffect(StatusEffects.Blackout))
         {
            clearOutput();
            outputText("You try to ready a special attack, but you can\'t.  <b>Your ability to use physical special attacks was interrupted due to Blackout, and now you\'ve wasted a chance to attack!</b>\n\n");
            enemyAI();
            return;
         }
         if(player.hasStatusEffect(StatusEffects.TaintedMind))
         {
            combat.taintedMindAttackAttempt();
            return;
         }
         submenu(this.physpButtons,this.mainMenu);
      }
      
      internal function submenuSpells() : void
      {
         if(inCombat && player.hasStatusEffect(StatusEffects.Sealed) && (player.statusEffectv2(StatusEffects.Sealed) == 2 || player.statusEffectv2(StatusEffects.Sealed) == 10))
         {
            clearOutput();
            if(player.statusEffectv2(StatusEffects.Sealed) == 2)
            {
               outputText("You reach for your magic, but you just can\'t manage the focus necessary.  <b>Your ability to use magic was sealed, and now you\'ve wasted a chance to attack!</b>\n\n");
            }
            if(player.statusEffectv2(StatusEffects.Sealed) == 10)
            {
               outputText("You try to use magic but you are currently silenced by the alraune vines!\n\n");
            }
            enemyAI();
            return;
         }
         if(inCombat && player.hasStatusEffect(StatusEffects.Blackout))
         {
            clearOutput();
            outputText("You reach for your magic, but you just can\'t manage the focus necessary.  <b>Your ability to use magic was interrupted due to Blackout, and now you\'ve wasted a chance to attack!</b>\n\n");
            enemyAI();
            return;
         }
         submenu(this.spellBookButtons,this.mainMenu,0,false);
      }
      
      internal function submenuSoulforce() : void
      {
         submenu(this.soulforceButtons,this.mainMenu);
      }
      
      internal function submenuOther() : void
      {
         submenu(this.otherButtons,this.mainMenu);
      }
   }
}

