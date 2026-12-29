package classes.Scenes.NPCs {
import classes.*;
import classes.Scenes.SceneLib;
import classes.GlobalFlags.kFLAGS;
import classes.internals.*;

/** The living chimera's combat body; defeat destroys no soul-anchor. */
public class ZenniBoss extends Monster {
    private var round:int = 0;
    private var perfect:Boolean = false;
    private var lastSignature:int = -10;
    private var lastRenewal:int = -10;
    private var lastEyes:int = -10;
    private var lastSynthesis:int = -10;
    private var rebirthUsed:Boolean = false;
    private var lastMove:int = -1;
    // Per-fight observations only. Zenni does not inspect unobserved resistances.
    private var moveEvidence:Array = [1,1,1,1,1,1,1];
    private var moveTrials:Array = [0,0,0,0,0,0,0];
    private function selectTactic():int {
        var scores:Array = [1.30,1.15,1.20,1.05,1.15,0.25,1.10];
        if (player.hasStatusEffect(StatusEffects.IzmaBleed)) {scores[0]+=1.0; scores[6]+=.65;}
        if (player.hasStatusEffect(StatusEffects.PoisonDoT)) {scores[1]+=.55; scores[6]+=.45;}
        if (player.hasStatusEffect(StatusEffects.Blind)) scores[0]+=.90;
        if (player.hasStatusEffect(StatusEffects.BurnDoT)) scores[6]+=.65;
        if (player.hasStatusEffect(StatusEffects.Stunned)) scores[4]-=1.35;
        if (HP < maxHP()*.30) scores[5]+=3.8;
        else if (HP < maxHP()*.55) scores[5]+=1.5;
        if (round-lastSignature < 5) scores[2]=-500;
        if (round-lastEyes < 6) scores[4]=-500;
        if (round-lastRenewal < 4 || HP > maxHP()*.98) scores[5]=-500;
        if (round-lastSynthesis < 3) scores[6]=-500;
        for (var i:int=0;i<7;i++) {
            if (scores[i]<0) continue;
            // Improve the weight of a move when it has actually worked against this opponent.
            if (i!=5 && moveTrials[i]>0) scores[i]+=(Number(moveEvidence[i])-1)*1.1;
            if (i==lastMove) scores[i]-=1.25;
        }
        // The Prototype deliberately experiments more often. The Perfected form
        // follows evidence and tactical combinations, with some personality left.
        if (rand(100) < (perfect?12:28)) {
            var exploratory:Array=[];
            for(i=0;i<7;i++) if (scores[i]>-100) exploratory.push(i);
            return exploratory[rand(exploratory.length)];
        }
        var winner:int=0;
        var best:Number=-999;
        for(i=0;i<7;i++) {
            var jitter:Number=rand(100)*.005;
            if (scores[i]+jitter>best) {best=scores[i]+jitter;winner=i;}
        }
        return winner;
    }
    private function recordTactic(index:int, hpBefore:Number):void {
        if (index<0 || index>=7 || index==5) return;
        var dealt:Number=Math.max(0,hpBefore-player.HP);
        var expected:Number=Math.max(1,(str+inte+wis)*.24);
        var observation:Number=Math.min(2.5,dealt/expected);
        var trials:Number=Number(moveTrials[index]);
        moveEvidence[index]=(Number(moveEvidence[index])*Math.min(trials,3)+observation)/(Math.min(trials,3)+1);
        moveTrials[index]=trials+1;
    }


    // Shared toxin gland: every natural puncture introduces the same mixture.
    private function combinedVenom(physical:Number):void {
        player.takePhysDamage(Math.round(physical), true);
        var t:Number = Math.round(inte * .065);
        player.takePoisonDamage(Math.round(t * 1.8), true);
        player.takeAcidDamage(Math.round(t * 1.3), true);
        if (perfect) {
            player.takeFireDamage(t, true);
            player.takeIceDamage(t, true);
            player.takeLightningDamage(t, true);
            player.takeWaterDamage(t, true);
            player.takeEarthDamage(t, true);
            player.takeWindDamage(t, true);
            player.takeDarknessDamage(t, true);
        }
        ZenniCombatEffects.attemptPlayer(0,perfect?75:45);
        if (perfect) ZenniCombatEffects.attemptPlayer(9,35);
        if (!player.statStore.hasBuff("ZenniToxin")) player.buff("ZenniToxin").withText("Composite Venom").addSpe(-6).combatTemporary(2);
    }

    // Phoenix/dragon breath, aquatic vapor, manticore acid and siren resonance.
    private function chromaticBreathstorm():void {
        outputText(perfect ? "Zenni's six eyes narrow as her wings flare. She inhales once, then releases a braided storm of fire, frost, lightning, corrosive mist and mineral-laden wind. Beneath it runs a ringing note that makes the air itself shudder. " : "Zenni fans a fierce sheet of golden-red fire and heated wind toward you. ");
        var d:Number = Math.round((inte + wis) * .105);
        if (!perfect) {
            player.takeFireDamage(d*1.6,true);
            player.takeWindDamage(d*.6,true);
            ZenniCombatEffects.attemptPlayer(2,45);
            return; // No dragon-derived elemental breath before Final Integration.
        }
        player.takeFireDamage(d, true);
        player.takeIceDamage(d, true);
        player.takeLightningDamage(d, true);
        player.takeWaterDamage(d, true);
        player.takeEarthDamage(d, true);
        player.takeWindDamage(d, true);
        player.takeDarknessDamage(d, true);
        player.takeAcidDamage(d, true);
        player.takePoisonDamage(d, true);
        player.takeMagicDamage(d, true);
        ZenniCombatEffects.attemptPlayer(2,55);
        ZenniCombatEffects.attemptPlayer(4,45);
        if (perfect && flags[kFLAGS.ZENNI_DRAGON_SPECIAL] > 0) {
            outputText("The inferno contracts into a white-hot spear of flame, burning more fiercely than the surrounding blaze. ");
            player.takeFireDamage(Math.round(d * 1.5), true);
        }
    }

    // These are six real, separate eye functions, usable alone or as an omnicast.
    private function eyeRay(eye:int, reduced:Boolean=false):void {
        var factor:Number = reduced ? .5 : 1;
        switch (eye) {
        case 0:
            outputText("Her gold eye follows the smallest shift in your stance, anticipating your next step. ");
            if (!player.statStore.hasBuff("ZenniPredatorSight")) player.buff("ZenniPredatorSight").withText("Predator's Sight").addSpe(perfect ? (reduced ? -6 : -15) : -4).combatTemporary(2);
            break;
        case 1:
            outputText("The green eye measures your exposed joints; a precise claw darts toward the opening. ");
            if (!player.statStore.hasBuff("ZenniAnalysis")) player.buff("ZenniAnalysis").withText("Anatomical Analysis").addTou(perfect ? (reduced ? -8 : -20) : -5).combatTemporary(2);
            player.takePhysDamage(Math.round(str * .25 * factor), true);
            break;
        case 2:
            outputText(perfect ? "Her violet eye flashes with branching patterns; the plates along her ribs tighten. " : "The violet eye narrows as Zenni adjusts her posture beneath her laboratory coat. ");
            if (!statStore.hasBuff("ZenniMysticSight")) this.buff("ZenniMysticSight").withText("Mystic Sight").addWis(perfect ? (reduced ? 12 : 35) : 7).combatTemporary(2);
            break;
        case 3:
            outputText(perfect ? "The red eye fixes on a gap in your guard; a narrow ray follows her pointed finger. " : "The red eye follows an exposed joint; one of her lower hands snaps toward it. ");
            if (perfect) player.takeMagicDamage(Math.round(inte * .3 * factor), true);
            else player.takePhysDamage(Math.round(str * .12 * factor), true);
            break;
        case 4:
            outputText("Her blue eye holds yours; for a moment it is difficult to trust the ground beneath your feet. ");
            if (perfect && !player.statStore.hasBuff("ZenniDominionMind")) player.buff("ZenniDominionMind").withText("Dominion Gaze").addInt(reduced ? -5 : -12).combatTemporary(2);
            else if (!perfect && !player.statStore.hasBuff("ZenniEarlyAnalysis")) player.buff("ZenniEarlyAnalysis").withText("Sixfold Analysis").addSpe(-4).combatTemporary(2);
            break;
        default:
            outputText("Her pink eye shifts ahead of your movement, giving Zenni a moment's warning. ");
            if (!statStore.hasBuff("ZenniPrediction")) this.buff("ZenniPrediction").withText("Combat Prediction").addSpe(perfect ? (reduced ? 14 : 40) : 8).combatTemporary(2);
            break;
        }
    }

    private function sixfoldPetrifyingOmnicast():void {
        outputText(perfect ? "Six mismatched eyes open to their fullest. Their rays cross in midair, each seeking a different weakness; a gorgon's mineralizing gaze runs through the pattern. " : "Zenni's six eyes study your footing, breath, and balance, building a picture of your weaknesses. ");
        for (var i:int=0;i<6;i++) eyeRay(i,true);
        if (perfect) {
            outputText("Her integrated gaze tries to lock muscle and mineral into a single rigid shape. ");
            var result:String = ZenniCombatEffects.attemptPlayer(10,25);
            outputText(result == "applied" ? "Your limbs stiffen under the mineralizing pressure. " : "You resist the petrifying focus. ");
            ZenniCombatEffects.attemptPlayer(5,40);
        } else {
            outputText("The six sensory channels give Zenni a clearer view of your next movement, but no petrifying power. ");
        }
    }

    private function fourfoldWingPounce():void {
        outputText("Zenni launches herself on a flash of searing fire, all four clawed hands striking in a staggered sequence. Her wings beat once to drive the last blow home. ");
        combinedVenom(str * .7 + weaponAttack);
        ZenniCombatEffects.attemptPlayer(1,perfect?60:35);
        player.takeWindDamage(Math.round(wis * .18), true);
        player.takeFireDamage(Math.round(inte * .18), true);
    }

    private function scorpionTailSweep():void {
        outputText(perfect ? "Her ridged scorpion tail sweeps across your footing, then curves back so the oversized stinger can pierce your guard. One wing shields her as she strikes. " : "Zenni uses her lower pair of clawed hands to sweep your guard aside while the upper pair drives a venomous strike home. ");
        combinedVenom(str * .65 + weaponAttack);
        ZenniCombatEffects.attemptPlayer(3,perfect?65:35);
        player.addCombatBuff('spe', -10, perfect ? "Stinger Sweep" : "Claw Sweep", "ZenniSweep");
    }

    private function resonantCataclysm():void {
        outputText(perfect ? "Zenni's voice climbs to a needle-sharp pitch, then drops into a full-throated roar. The sounds lock together, shaking the air and scattering your concentration. " : "Zenni releases a harsh vibration from her engineered throat, beating her wings to amplify the sound. ");
        if (perfect) {
            player.takeMagicDamage(Math.round(wis * .5), true);
            player.takePsychicDamage(Math.round(wis * .25), true);
            ZenniCombatEffects.attemptPlayer(6,40);
            ZenniCombatEffects.attemptPlayer(7,35);
        } else player.takePhysDamage(Math.round(wis * .30), true); // Engineered vibration, NOT Siren song.
        player.takeWindDamage(Math.round(wis * .36), true);
        if (!player.statStore.hasBuff("ZenniResonanceMind")) player.buff("ZenniResonanceMind").withText(perfect ? "Resonant Cataclysm" : "Engineered Resonance").addInt(perfect?-12:-5).combatTemporary(2);
        if (!player.statStore.hasBuff("ZenniResonanceMove")) player.buff("ZenniResonanceMove").withText(perfect ? "Resonant Cataclysm" : "Engineered Resonance").addSpe(perfect?-10:-5).combatTemporary(2);
    }

    private function totalAdaptation():void {
        lastRenewal = round;
        outputText(perfect ? "Zenni presses her four palms to the ground for a heartbeat. Torn scales knit together as the living patterns beneath them rearrange, thickening where you last struck. " : "Zenni braces herself with all four hands. Injured tissue draws together beneath her coat as her body redirects its reserves to healing. ");
        HP = Math.min(maxHP(), HP + Math.round(maxHP() * (perfect ? .15 : .10)));
        if (!statStore.hasBuff("ZenniAdaptation")) this.buff("ZenniAdaptation").withText(perfect ? "Total Adaptation" : "Emergency Reconstruction").addTou(perfect ? 55 : 20).combatTemporary(2);
        if (perfect && !statStore.hasBuff("ZenniAdaptationMagic")) this.buff("ZenniAdaptationMagic").withText("Total Adaptation").addWis(35).combatTemporary(2);
    }

    /** Prototype: two potentially mismatched engineered reactions, 15% partial failure. */
    private function unstableSynthesis():void {
        lastSynthesis=round;
        var recipes:Array = [[2,3],[0,1],[2,4],[3,8],[8,5],[6,7],[0,9],[2,11],[5,6],[3,4]];
        var choice:int = rand(recipes.length);
        var reagents:Array = recipes[choice];
        outputText("Zenni breaks two sealed ampoules into a shaking brass mixer. \"The proportions are close enough. I think.\" ");
        var unstable:Boolean = rand(100)<15;
        if (unstable) {
            outputText("The mixture spatters harmlessly against the stone. Zenni watches it settle. \"Interesting. That was not the intended result.\" ");
            player.takeAcidDamage(Math.round(inte*.08),true);
            return;
        }
        player.takePhysDamage(Math.round(str*.20),true);
        player.takeAcidDamage(Math.round(inte*.18),true);
        for each(var effect:int in reagents) ZenniCombatEffects.attemptPlayer(effect,45);
    }
    /** Perfected: evaluates existing conditions and blends THREE controlled effects. */
    private function controlledSynthesis():void {
        lastSynthesis=round;
        var picks:Array;
        if (player.hasStatusEffect(StatusEffects.IzmaBleed)) picks=[0,3,9];
        else if (player.hasStatusEffect(StatusEffects.BurnDoT)) picks=[4,6,13];
        else if (player.hasStatusEffect(StatusEffects.Blind)) picks=[1,8,12];
        else picks=[0,2,8];
        outputText("Zenni lifts three different reagents with her lower hands. \"Now the reactions cooperate.\" She releases a precise chemical-and-resonance cascade. ");
        player.takeAcidDamage(Math.round(inte*.22),true);
        player.takePsychicDamage(Math.round(wis*.16),true);
        for each(var effect:int in picks) ZenniCombatEffects.attemptPlayer(effect,68);
    }
    private function pandorasGenesis():void {
        if (!perfect) { sixfoldPetrifyingOmnicast(); return; }
        outputText("Zenni spreads her blazing wings. Six different eyes flare as her four arms align rows of prepared toxins. Her scorpion stinger trembles, and a perfectly controlled note threads the air. \"Pandora's Genesis. Let us see what you can withstand.\"\n\n");
        ZenniCombatEffects.pandoraPlayer();
    }

    /** Called only by the central HP defeat check; friendly sparring is nonlethal. */
    public function tryPhoenixRebirth():Boolean {
        if (rebirthUsed || HP > minHP() || !SceneLib.zenniScene.isLethalFight()) return false;
        rebirthUsed = true;
        HP = Math.max(1,Math.round(maxHP()*(perfect ? .60 : .30)));
        outputText("Zenni's body falls, then both fiery wings ignite from root to tip. Flame stitches living tissue back together. She rises, drawing one ragged breath as a ring of fire sweeps outward.\n\n");
        player.takeFireDamage(Math.round(inte*(perfect?.30:.18)),true);
        if (perfect) player.takeWindDamage(Math.round(wis*.12),true);
        if (hasStatusEffect(StatusEffects.Stunned)) removeStatusEffect(StatusEffects.Stunned);
        return true;
    }

    override protected function performCombatAction():void {
        round++;
        // Passive living regeneration, including prototype. Does not count as an action.
        if (HP > 0 && HP < maxHP()) {
            HP = Math.min(maxHP(), HP + Math.round(maxHP() * .05));
            outputText(perfect ? "A thin wound across Zenni's scales closes over fresh tissue. " : "A thin wound along Zenni's dark skin closes over fresh tissue. ");
        }
        var forced:int=int(flags[kFLAGS.ZENNI_DEBUG_FORCED_MOVE]);
        if (forced > 0) flags[kFLAGS.ZENNI_DEBUG_FORCED_MOVE] = 0;
        // Pandora ALWAYS uses the first regular turn, not a free turn. Debug forcing
        // explicitly bypasses it so each individual weapon remains testable.
        if (perfect && round == 1 && forced == 0) {pandorasGenesis(); return;}
        var choice:int=forced>0 ? forced-1 : selectTactic();
        if (forced >= 7 && forced <= 12) {eyeRay(forced-7); return;}
        if (forced == 13) choice=6; // forced synthesis
        if (forced == 14) choice=13; // forced perfected opener
        lastMove=choice;
        var hpBefore:Number=player.HP;
        switch(choice) {
        case 0: fourfoldWingPounce(); break;
        case 1: scorpionTailSweep(); break;
        case 2: lastSignature=round;chromaticBreathstorm(); break;
        case 3: resonantCataclysm(); break;
        case 4: lastEyes=round;sixfoldPetrifyingOmnicast(); break;
        case 5: totalAdaptation(); break;
        case 6: if (perfect) controlledSynthesis(); else unstableSynthesis(); break;
        case 13: pandorasGenesis(); break; // debug test #14
        default: fourfoldWingPounce(); break;
        }
        if (forced==0) recordTactic(choice,hpBefore);
    }
    // Physical resilience, magical resistance, environmental adaptation and toxin immunity.
    // These are direct damage hooks rather than purely descriptive bonuses.
    override public function takePhysDamage(damage:Number, display:Boolean=false, hit:Number=1, soulskilluse:Boolean=false):Number {
        return super.takePhysDamage(Math.round(damage*.90),display,hit,soulskilluse);
    }
    override public function takeMagicDamage(damage:Number, display:Boolean=false):Number {
        return super.takeMagicDamage(Math.round(damage*(perfect?.80:.95)),display);
    }
    override public function takeFireDamage(damage:Number, display:Boolean=false):Number {
        return super.takeFireDamage(Math.round(damage*.50),display);
    }
    override public function takeIceDamage(damage:Number, display:Boolean=false):Number {
        return super.takeIceDamage(Math.round(damage*(perfect?.50:.85)),display);
    }
    override public function takeLightningDamage(damage:Number, display:Boolean=false):Number {
        return super.takeLightningDamage(Math.round(damage*(perfect?.50:.85)),display);
    }
    override public function takeAcidDamage(damage:Number, display:Boolean=false):Number {
        return super.takeAcidDamage(Math.round(damage*.40),display);
    }
    override public function takeWaterDamage(damage:Number, display:Boolean=false):Number {
        return super.takeWaterDamage(Math.round(damage*(perfect?.60:.90)),display);
    }
    override public function takeEarthDamage(damage:Number, display:Boolean=false):Number {
        return super.takeEarthDamage(Math.round(damage*(perfect?.60:.90)),display);
    }
    override public function takeWindDamage(damage:Number, display:Boolean=false):Number {
        return super.takeWindDamage(Math.round(damage*.60),display);
    }
    override public function takePoisonDamage(damage:Number, display:Boolean=false):Number {
        return 0;
    }
    override public function defeated(hpVictory:Boolean):void { SceneLib.zenniScene.afterVictory(); }
    override public function won(hpVictory:Boolean, pcCameWorms:Boolean):void { SceneLib.zenniScene.afterDefeat(); }
    public function ZenniBoss() {
        perfect = SceneLib.zenniScene.isPerfected();
        this.a = "";
        this.short = "Zenni";
        this.imageName = "zenni";
        // Required Monster initialization phases. The long description MUST be set
        // through the setter; overriding its getter bypasses the validation marker.
        this.long = perfect
            ? "Zenni plants her bare, human-shaped feet, each covered in fine scales and tipped with five black claws. Dark brown plated scales cover her chest and abdomen, while green, blue, violet, pink and black scales overlap in irregular patterns over four arms and both legs. Six differently colored eyes shine above small fangs and short teal-and-magenta-streaked hair. Curving horns crown her head. Her two enormous, flame-bright feathered wings flare wide. An armored scorpion tail coils beside her, with an oversized hooked stinger raised and ready."
            : "Zenni faces you barefoot in her altered white laboratory coat, its four sleeves framing two pairs of dark-skinned, humanoid hands with five claws apiece. The five toes of each human-shaped foot also end in claws. Small iridescent graft marks break her smooth, deep brown skin. Six different eyes shine beneath curved horns, and her short black hair is streaked teal and magenta. Great crimson-and-gold feathered wings flare behind her.";
        createVagina(true, VaginaClass.WETNESS_NORMAL, VaginaClass.LOOSENESS_TIGHT);
        createBreastRow(Appearance.breastCupInverse("C"));
        this.tallness = 74;
        this.drop = NO_DROP;
        // Fixed biological baseline: player levels below 80/123 cannot weaken her.
        // Above that threshold, only Zenni's own stats and defenses grow.
        var challengerLevel:int = ZenniScaling.effectiveLevel(player.level, perfect);
        initStrTouSpeInte(
            ZenniScaling.scale(perfect?780:600,player.level,perfect),
            ZenniScaling.scale(perfect?900:600,player.level,perfect),
            ZenniScaling.scale(perfect?1000:600,player.level,perfect),
            ZenniScaling.scale(perfect?715:600,player.level,perfect));
        initWisLibSensCor(ZenniScaling.scale(perfect?700:600,player.level,perfect),250,100,50);
        this.weaponName = "claws";
        this.weaponVerb = "rakes";
        this.weaponAttack = ZenniScaling.scale(perfect?300:150,player.level,perfect);
        this.armorName = perfect ? "interlocking chimeric hide" : "reinforced laboratory coat";
        this.armorDef = ZenniScaling.scale(perfect?1000:300,player.level,perfect);
        this.armorMDef = ZenniScaling.scale(perfect?540:75,player.level,perfect);
        this.bonusHP = ZenniScaling.scale(perfect?10000:500,player.level,perfect);
        this.lustVuln = perfect?.10:.25;
        this.level = challengerLevel;
        this.gems = 0;
        checkMonster();
    }
}
}
