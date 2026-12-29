package classes.Scenes.NPCs {
import classes.*;
import classes.GlobalFlags.kFLAGS;
import classes.Scenes.SceneLib;

/**
 * Zenni-specific debuffs. No unrelated monster gets this kit or inherits its behavior.
 * Each attempt is independent; a pre-existing condition is not stacked indefinitely.
 * IDs 0..13 are stable for the debug/test documentation.
 * Player vocal suppression is checked by the existing spell menu, and player
 * RegenInhibitor halves combat healing through HPChange. Direct scripted heals
 * may bypass it. Monster vocal suppression uses a two-turn INT penalty because
 * the generic enemy AI has no universal spellcasting lock. Mineralization and
 * stun share native Stunned and cannot stack into an indefinite lock.
 */
public class ZenniCombatEffects {
    public static const NAMES:Array = ["poison", "bleeding", "burning", "corrosion", "frostburn", "blindness",
        "confusion", "vocal suppression", "slowing", "regeneration inhibition", "petrification", "stun",
        "weakness", "magical vulnerability"];

    public static function attemptPlayer(id:int, chance:int, force:Boolean=false):String {
        var target:Player = CoC.instance.player;
        if (id < 0 || id >= NAMES.length) return "invalid";
        if ((id == 5 && target.isImmuneToBlind()) || ((id == 10 || id == 11) && target.hasPerk(PerkLib.Resolute))) return "immune";
        if ((id == 10 || id == 11) && target.hasStatusEffect(StatusEffects.Stunned)) return "already active";
        // Repeated application does not turn ordinary disabling effects into permanent locks.
        if (!force && Math.random() * 100 >= Math.max(5, Math.min(90, chance - Math.max(0, target.wis - 200) * .025))) return "resisted";
        switch (id) {
        case 0:
            if (!target.hasStatusEffect(StatusEffects.PoisonDoT)) target.createStatusEffect(StatusEffects.PoisonDoT,3,.02,0,0);
            break;
        case 1:
            if (!target.hasStatusEffect(StatusEffects.IzmaBleed)) target.createStatusEffect(StatusEffects.IzmaBleed,3,0,0,0);
            break;
        case 2:
            if (!target.hasStatusEffect(StatusEffects.BurnDoT)) target.createStatusEffect(StatusEffects.BurnDoT,3,.02,0,0);
            break;
        case 3:
            if (!target.hasStatusEffect(StatusEffects.AcidDoT)) target.createStatusEffect(StatusEffects.AcidDoT,3,.02,1,0);
            break;
        case 4:
            if (!target.hasStatusEffect(StatusEffects.FrostburnDoT)) target.createStatusEffect(StatusEffects.FrostburnDoT,3,.01,0,0);
            break;
        case 5:
            if (!target.hasStatusEffect(StatusEffects.Blind)) target.createStatusEffect(StatusEffects.Blind,2,0,0,0);
            break;
        case 6:
            if (!target.hasStatusEffect(StatusEffects.Confusion)) target.createStatusEffect(StatusEffects.Confusion,1,0,0,0);
            break;
        case 7:
            if (!target.hasStatusEffect(StatusEffects.ZenniVocalSuppression)) target.createStatusEffect(StatusEffects.ZenniVocalSuppression,2,0,0,0);
            break;
        case 8:
            if (!target.statStore.hasBuff("ZenniSlow")) target.buff("ZenniSlow").withText("Sensory Disruption").addSpe(-12).combatTemporary(2);
            break;
        case 9:
            // Combat-limited RegenInhibitor is also recognized by PlayerController.HPChange.
            if (!target.hasStatusEffect(StatusEffects.RegenInhibitor)) target.createStatusEffect(StatusEffects.RegenInhibitor,3,0,0,0);
            break;
        case 10:
        case 11:
            if (!target.hasStatusEffect(StatusEffects.Stunned)) target.createStatusEffect(StatusEffects.Stunned,1,0,0,0);
            break;
        case 12:
            if (!target.statStore.hasBuff("ZenniWeak")) target.buff("ZenniWeak").withText("Biomechanical Weakness").addStr(-15).combatTemporary(2);
            break;
        case 13:
            if (!target.statStore.hasBuff("ZenniArcane")) target.buff("ZenniArcane").withText("Resonant Vulnerability").addWis(-15).combatTemporary(2);
            break;
        }
        return "applied";
    }

    public static function attemptMonster(target:Monster, id:int, chance:int, force:Boolean=false):String {
        if (id < 0 || id >= NAMES.length) return "invalid";
        if (target.HP <= target.minHP()) return "target defeated";
        if ((id == 5 && target.isImmuneToBlind()) || ((id == 10 || id == 11) && target.monsterIsStunned())) return "immune/active";
        if (!force && Math.random() * 100 >= Math.max(5, Math.min(90, chance - Math.max(0, target.wis - 200) * .025))) return "resisted";
        switch (id) {
        case 0:
            if (!target.hasStatusEffect(StatusEffects.PoisonDoT)) target.createStatusEffect(StatusEffects.PoisonDoT,3,.02,0,0);
            break;
        case 1:
            if (!target.hasStatusEffect(StatusEffects.ZenniBloodLoss)) target.createStatusEffect(StatusEffects.ZenniBloodLoss,3,0,0,0);
            break;
        case 2:
            if (!target.hasStatusEffect(StatusEffects.BurnDoT)) target.createStatusEffect(StatusEffects.BurnDoT,3,.02,0,0);
            break;
        case 3:
            if (!target.hasStatusEffect(StatusEffects.AcidDoT)) target.createStatusEffect(StatusEffects.AcidDoT,3,.02,1,0);
            break;
        case 4:
            if (!target.hasStatusEffect(StatusEffects.FrostburnDoT)) target.createStatusEffect(StatusEffects.FrostburnDoT,3,.01,0,0);
            break;
        case 5:
            if (!target.hasStatusEffect(StatusEffects.Blind)) target.createStatusEffect(StatusEffects.Blind,2,0,0,0);
            break;
        case 6:
            if (!target.hasStatusEffect(StatusEffects.ConfusionM)) target.createStatusEffect(StatusEffects.ConfusionM,2,0,0,0);
            break;
        case 7:
            // Enemy AI has no universal silence gate: a bounded magical-stat debuff.
            if (!target.statStore.hasBuff("ZenniMute")) target.buff("ZenniMute").withText("Resonance Suppression").addInt(-18).combatTemporary(2);
            break;
        case 8:
            if (!target.statStore.hasBuff("ZenniSlow")) target.buff("ZenniSlow").withText("Sensory Disruption").addSpe(-12).combatTemporary(2);
            break;
        case 9:
            if (!target.hasStatusEffect(StatusEffects.RegenInhibitor)) target.createStatusEffect(StatusEffects.RegenInhibitor,3,0,0,0);
            break;
        case 10:
        case 11:
            if (!target.monsterIsStunned()) target.createStatusEffect(StatusEffects.Stunned,1,0,0,0);
            break;
        case 12:
            if (!target.statStore.hasBuff("ZenniWeak")) target.buff("ZenniWeak").withText("Biomechanical Weakness").addStr(-15).combatTemporary(2);
            break;
        case 13:
            if (!target.statStore.hasBuff("ZenniArcane")) target.buff("ZenniArcane").withText("Resonant Vulnerability").addWis(-15).combatTemporary(2);
            break;
        }
        return "applied";
    }

    /** Only perfected Zenni calls this. Consumes ONE normal turn. */
    public static function pandoraPlayer():void {
        var applied:int=0, resisted:int=0, protectedCount:int=0;
        // Stun and mineralization are separate rolls, but never form a double stun.
        for (var id:int=0;id<NAMES.length;id++) {
            var result:String=attemptPlayer(id, id==10?18:(id==11?13:58));
            if (result=="applied") applied++;
            else if (result=="resisted") resisted++;
            else protectedCount++;
        }
        EngineCore.outputText("Fourteen distinct reactions race through the air. " + applied + " take hold, " + resisted +
            " fail to overcome your resistance, and " + protectedCount + " are blocked or already active.\n\n");
    }
    public static function pandoraMonster(target:Monster):void {
        var applied:int=0, resisted:int=0, protectedCount:int=0;
        for (var id:int=0;id<NAMES.length;id++) {
            var result:String=attemptMonster(target,id,id==10?18:(id==11?13:58));
            if (result=="applied") applied++;
            else if (result=="resisted") resisted++;
            else protectedCount++;
        }
        EngineCore.outputText("Her fourteen reagents and signals reach [themonster]: " + applied + " effects take hold, " +
            resisted + " are resisted, and " + protectedCount + " are blocked or already active.\n\n");
    }
}
}
