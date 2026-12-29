package classes.Items.Consumables
{
   import classes.*;
   import classes.GlobalFlags.kFLAGS;
   import classes.Items.Consumable;
   import classes.Scenes.SceneLib;
   
   public class HollowStarConcordance extends Consumable
   {
      
      public function HollowStarConcordance()
      {
         super("HStarCon","Star Core","the Hollow Star Concordance",10000,"A singular alchemical survival core from Zenni\'s Hollow Star annex. Attuning it grants permanent resilience and survivability; she cannot use it without destabilizing Phoenix Rebirth.");
      }
      
      override public function useItem() : Boolean
      {
         clearOutput();
         if(flags[kFLAGS.ZENNI_STAR_ATTUNED] != 0 || player.statStore.hasBuff("ZenniHollowStar"))
         {
            outputText("The Concordance stirs once in your hands, then settles. Whatever it had to give is already part of you. It will not attune a second time; you may keep it as a relic.\n\n");
            SceneLib.inventory.returnItemToInventory(this);
            return true;
         }
         outputText("The Concordance opens into a ring of pale light. Its pulse moves closer to yours until you can no longer distinguish them. Zenni\'s reconstructed phoenix heart could not have accepted this rhythm, but yours does. Your breathing steadies. Old wounds close. The little star dims as its one attunement takes hold.\n\n");
         if(!player.hasPerk(PerkLib.Diehard))
         {
            player.createPerk(PerkLib.Diehard,0,0,0,0);
         }
         if(!player.hasPerk(PerkLib.ImprovedDiehard))
         {
            player.createPerk(PerkLib.ImprovedDiehard,0,0,0,0);
         }
         if(!player.hasPerk(PerkLib.Regeneration))
         {
            player.createPerk(PerkLib.Regeneration,0,0,0,0);
         }
         flags[kFLAGS.ZENNI_STAR_ATTUNED] = 1;
         player.buff("ZenniHollowStar").withText("Hollow Star Concordance").addTou(200).addWis(100);
         player.HP = player.maxHP();
         outputText("The effects remain with you: Diehard, Improved Diehard, Regeneration, 200 Toughness, 100 Wisdom, and restored health.\n\n");
         return false;
      }
   }
}

