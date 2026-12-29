package classes.Scenes.NPCs {
import classes.*;
import classes.GlobalFlags.kFLAGS;
import classes.display.SpriteDb;
import classes.Scenes.SceneLib;
import classes.Scenes.Dungeons.DungeonAbstractContent;
import classes.Scenes.NPCs.ZenniBoss;
import classes.Scenes.NPCs.HollowStarComposite;
import classes.Scenes.NPCs.HollowStarWarden;


/** Zenni, the Perfected Chimera. */
public class ZenniScene extends BaseContent {
    private static const MET:int = kFLAGS.ZENNI_MET;
    private static const DRAGON:int = kFLAGS.ZENNI_SAMPLE_DRAGON;
    private static const SPHINX:int = kFLAGS.ZENNI_SAMPLE_SPHINX;
    private static const SIREN:int = kFLAGS.ZENNI_SAMPLE_SIREN;
    private static const MANTICORE:int = kFLAGS.ZENNI_SAMPLE_MANTICORE;
    private static const EMBER_INGESTED:int = kFLAGS.ZENNI_EMBER_BLOOD_INGESTED;
    private static const PHYL_DESTROYED_PRE:int = kFLAGS.ZENNI_PHYLACTERY_DESTROYED_PRE_MEETING;
    private static const BETRAYED:int = kFLAGS.ZENNI_BETRAYED;
    private static const SLEEP_AMBUSH_DONE:int = kFLAGS.ZENNI_SLEEP_AMBUSH_DONE;
    private static const LAB_CONFRONTATIONS:int = kFLAGS.ZENNI_LAB_CONFRONTATIONS;

    private static const LAB:int = kFLAGS.ZENNI_LAB_UNLOCKED;
    private static const STAR:int = kFLAGS.ZENNI_HOLLOW_STAR_ENTERED;
    private static const REVEAL:int = kFLAGS.ZENNI_PHYLACTERY_REVEALED;
    private static const FOLLOWER:int = kFLAGS.ZENNI_FOLLOWER;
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

    // Menu context is transient; party membership and conversation progress live in save flags.
    private var atCamp:Boolean = false;
    // Only the one-time ambush itself is saved. Combat origin is temporary UI state.
    private var sleepAmbushCombat:Boolean = false;

    public function ZenniScene() {}

    // Her field partnership has its own saved state. Zenni does not consume an
    // ordinary companion slot or require any Leadership perk.
    public function isTraveling():Boolean {
        if (flags[BETRAYED] > 0) {
            clearLegacySlots();
            return false;
        }
        // Seamlessly migrate pre-existing saves in which she was assigned to a
        // standard follower slot; free that slot for the original companion.
        if (flags[kFLAGS.PLAYER_COMPANION_0] == "Zenni" ||
            flags[kFLAGS.PLAYER_COMPANION_1] == "Zenni" ||
            flags[kFLAGS.PLAYER_COMPANION_2] == "Zenni" ||
            flags[kFLAGS.PLAYER_COMPANION_3] == "Zenni") {
            flags[FOLLOWER] = 1;
            flags[kFLAGS.ZENNI_TRAVELING] = 1;
            clearLegacySlots();
        }
        return flags[FOLLOWER] > 0 && flags[kFLAGS.ZENNI_TRAVELING] > 0;
    }

    private function clearLegacySlots():void {
        if (flags[kFLAGS.PLAYER_COMPANION_0] == "Zenni") flags[kFLAGS.PLAYER_COMPANION_0] = "";
        if (flags[kFLAGS.PLAYER_COMPANION_1] == "Zenni") flags[kFLAGS.PLAYER_COMPANION_1] = "";
        if (flags[kFLAGS.PLAYER_COMPANION_2] == "Zenni") flags[kFLAGS.PLAYER_COMPANION_2] = "";
        if (flags[kFLAGS.PLAYER_COMPANION_3] == "Zenni") flags[kFLAGS.PLAYER_COMPANION_3] = "";
    }

    /** Persistent biological resources. Saved flags are independent of player HP. */
    public function partyMaxHP():Number {
        // The four samples do not grant perfected combat physiology until
        // Final Integration. HP has a form-specific minimum at every player level.
        var perfected:Boolean = isPerfected();
        return ZenniScaling.scale(perfected ? 3900 : 1600, player.level, perfected);
    }
    public function initializePartyBody():void {
        if (flags[kFLAGS.ZENNI_PARTY_INITIALIZED] != 0) return;
        flags[kFLAGS.ZENNI_PARTY_HP] = partyMaxHP();
        flags[kFLAGS.ZENNI_PARTY_INITIALIZED] = 1;
    }
    public function isLethalFight():Boolean { return flags[BETRAYED] > 0; }
    public function partyHP():Number {
        initializePartyBody();
        return Math.max(0, Math.min(partyMaxHP(), Number(flags[kFLAGS.ZENNI_PARTY_HP])));
    }
    public function partyAlive():Boolean { return partyHP() > 0; }
    /** Saved player preference, independent of the existing combat favourite editor. */
    public function isManualCombat():Boolean { return flags[kFLAGS.ZENNI_COMBAT_MODE] == 1; }
    public function healParty(n:Number):Number {
        var restored:Number = Math.max(0, Math.min(partyMaxHP() - partyHP(), Math.round(n)));
        flags[kFLAGS.ZENNI_PARTY_HP] = partyHP() + restored;
        return restored;
    }
    public function beginPartyTurn():void {
        initializePartyBody();
        if (partyHP() > 0) {
            flags[kFLAGS.ZENNI_PARTY_HP] = Math.min(partyMaxHP(), partyHP() + Math.round(partyMaxHP()*.04));
        }
        // Guard ends at the start of her next turn if it was not triggered.
        flags[kFLAGS.ZENNI_PARTY_GUARD] = 0;
    }
    /**
     * Enemy-turn damage routing for Zenni ONLY. A monster chooses its damage
     * target once per turn; every hit in that action uses the same target.
     * This does not redirect scripted non-damage effects or environmental harm.
     */
    public function redirectPartyDamage(damage:Number, damageType:Number):Number {
        if (!isTraveling() || !CoC.instance.inCombat || !partyAlive() || damage <= 0) return damage;
        if (CoC.instance.monster is ZenniBoss) return damage;
        var guarded:Boolean = flags[kFLAGS.ZENNI_PARTY_GUARD] > 0;
        var targeted:Boolean = SceneLib.combat.zenniEnemyTargetsFollower;
        if (!targeted && !guarded) return damage;
        // A genuine target takes the whole attack, rather than merely shielding
        // part of a hit aimed at the player. Guarded interception is partial.
        var redirected:Number = Math.max(1, Math.round(damage * (targeted ? 1 : .85)));
        var reduced:Number = Math.max(1, Math.round(redirected * (damageType <= 3 ? .70 : .80)));
        flags[kFLAGS.ZENNI_PARTY_HP] = Math.max(0, partyHP() - reduced);
        if (guarded) flags[kFLAGS.ZENNI_PARTY_GUARD] = 0;
        outputText(targeted ? "[Themonster] turns its attack on Zenni. She takes " + reduced + " damage. "
                           : "Zenni sweeps her blazing wings around you, taking " + reduced + " damage. ");
        if (partyHP() == 0 && !triggerPartyPhoenixRebirth()) onPartyDeath();
        return Math.max(0, damage - redirected);
    }
    /** Only runs after a fatal blow that Phoenix Rebirth did not reverse. */
    private function onPartyDeath():void {
        if (partyHP() > 0) return;
        removeFromTeam();
        outputText("Zenni collapses, her living body finally giving out. Her remaining soul-anchors begin rebuilding her back at camp. She will stay there until you ask her to travel again. ");
    }
    public function triggerPartyPhoenixRebirth():Boolean {
        if (!isTraveling() || partyHP() > 0 || flags[kFLAGS.ZENNI_PARTY_REBIRTH_USED] > 0 ||
            !CoC.instance.inCombat || CoC.instance.monster is ZenniBoss) return false;
        flags[kFLAGS.ZENNI_PARTY_REBIRTH_USED] = 1;
        var restored:Number = Math.max(1,Math.round(partyMaxHP() * (isPerfected() ? .60 : .30)));
        flags[kFLAGS.ZENNI_PARTY_HP] = restored;
        outputText("For an instant Zenni lies motionless. Then the roots of her feathered wings kindle, and fire races outward as living tissue pulls itself together. She rises, breathing hard. ");
        if (CoC.instance.monster.HP > CoC.instance.monster.minHP()) {
            SceneLib.combat.doMinionFireDamage(Math.round((isPerfected()?90:45) * (1 + (isPerfected()?4:2))),true,true);
            if (isPerfected() && CoC.instance.monster.HP > CoC.instance.monster.minHP()) SceneLib.combat.doMinionWindDamage(65,true,true);
        }
        return true;
    }
    public function recoverPartyBodyAtCamp():void {
        initializePartyBody();
        if (partyHP() <= 0) {
            flags[kFLAGS.ZENNI_PARTY_HP] = partyMaxHP();
            flags[kFLAGS.ZENNI_PARTY_GUARD] = 0;
        }
    }

    // A phylactery betrayal or a debug reset must not leave an illegal ghost party member.
    public function removeFromTeam():void {
        sleepAmbushCombat = false;
        flags[kFLAGS.ZENNI_TRAVELING] = 0;
        flags[kFLAGS.ZENNI_TURN_ACTED] = 0;
        flags[kFLAGS.ZENNI_PARTY_GUARD] = 0;
        clearLegacySlots();
    }

    public function firstMeeting():void {
        atCamp = false;
        sleepAmbushCombat = false;
        spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
        clearOutput();
        if (flags[MET] == 0) {
            flags[MET] = 1; flags[LAB] = 1;
            outputText("A narrow door opens in the cliff face. Beneath a worktable, a four-armed woman with short, tousled black hair streaked teal and magenta is arguing quietly with a machine. Her bare, five-toed feet grip the stone; every toe ends in a dark claw.\n\n");
            if (isPerfected()) outputText("Her coat is gone; dark brown segmented scales cover her torso, while green, blue, pink, violet and black scales follow the four arms and legs in uneven patterns. Six different eyes follow you beneath heavy curved horns. Fiery phoenix wings fill the doorway, and a broad scorpion tail turns its immense hooked stinger away from your feet.\n\n");
            else outputText("A dark-skinned woman straightens beneath the sleeves of a white laboratory coat, its four arm openings and split back clearly handmade. Her skin is deep brown, broken only by scattered iridescent graft marks at her shoulders and thighs. Six differently colored eyes regard you beneath curved horns, and her short black hair flashes teal and magenta in the light. Four clawed hands hold her tools. Great crimson-and-gold phoenix wings unfold behind her.\n\n");
            outputText("\"No, that's not where I put the valve.\" A metallic clatter follows. She peers out, sees you, and goes very still. \"Oh. Hello. How long have you been standing there?\"\n\n");
            outputText("She stands too quickly and bumps her head. \"Ow. Right. I'm Zenni. You're welcome to come in, provided you don't touch anything with a red ribbon on it. The blue ribbons are usually safe.\" She looks at a smoking beaker. \"Usually.\"\n\n");
            if (flags[PHYL_DESTROYED_PRE] > 0) outputText("For a moment she looks past you, distracted. \"I've had an unusually bad week. Never mind. You didn't come all this way to hear me complain.\"\n\n");
            outputText("\"I don't get many visitors. Most people take one look at the cliff and turn around.\" She moves a stack of notebooks from a chair. \"Sit, if you like. And tell me what brought you here.\"\n\n");
        } else {
            outputText("Zenni looks up from her notes, six mismatched eyes finding you at slightly different moments. One pair of clawed hands closes a notebook while the other steadies a beaker. \"There you are. I was going to take a break anyway.\" She sets down her pen. \"That's a lie, actually. But I can take one now.\"\n\n");
        }
        if (flags[BETRAYED] > 0) { betrayedEntrance(); return; }
        mainMenu();
    }

    private function hasAllSamples():Boolean {
        return flags[DRAGON] > 0 && flags[SPHINX] > 0 && flags[SIREN] > 0 && flags[MANTICORE] > 0;
    }
    /** Completion is separate from gathering ingredients. Older completed saves retain their form. */
    public function isPerfected():Boolean {
        if (flags[INTEGRATED] == 0 && hasAllSamples() && flags[SHOP] >= 2) {
            flags[INTEGRATED] = 1; // Migration: older builds set shop stage 2 after the original automatic transformation.
        }
        return flags[INTEGRATED] > 0 && hasAllSamples();
    }
    private function canBeginIntegration():Boolean {
        return hasAllSamples() && !isPerfected() && flags[BETRAYED] == 0;
    }

    public function enterLab():void {
        atCamp = false;
        spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
        sleepAmbushCombat = false;
        if (flags[BETRAYED] > 0) { betrayedEntrance(); return; }
        if (flags[MET] == 0) { firstMeeting(); return; }
        clearOutput();
        if (isPerfected()) outputText("The concealed entrance opens on its familiar counterweight. Zenni balances a screwdriver on the bridge of her nose while two lower, blue-and-violet-scaled hands steady a beaker. Six eyes catch you at once; the stinger of her coiled tail nudges a stool aside. Phoenix fire glows along her wings.\n\n");
        else outputText("The concealed entrance opens on its familiar counterweight. Zenni is trying to balance a screwdriver on the bridge of her nose while her lower pair of dark, clawed hands holds a beaker. One sleeve of her white four-armed lab coat has rolled up. Six differently colored eyes spot you; her great fiery wings twitch as she catches the falling tool and grins, showing a pair of sharp fangs.\n\n");
        outputText("\"Ah, good. I was wondering when you'd be back. Careful of the second floor tile. Nothing dangerous; I just haven't fixed the noise.\"\n\n");
        mainMenu();
    }
    private function mainMenu():void {
        spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
        menu();
        addButton(0, "Talk", talkMenu);
        addButton(1, "Research", researchMenu);
        addButton(2, "Samples", sampleMenu);
        addButton(3, "Shop", shopMenu);
        addButton(4, "Training", trainingMenu);
        addButton(5, "Lower Lab", lowerLab);
        addButton(6, "Company", companyMenu);
        addButton(7, "Journal", journal);
        addButton(8, "Leave", explorer.done);
        addButton(9, "Look at Zenni", lookAtZenni);
        addButton(11, "Her creations", daughtersMenu).hint("Meet four young people who began life as unplanned, sentient laboratory creations.");
        if (canBeginIntegration()) addButton(10, "Final Integration", prepareFinalIntegration).hint("All four authentic samples are ready; witness Zenni finish her transformation.");
    }

    /** Always matches her actual transformation flag, not just sample inventory. */
    private function lookAtZenni():void {
        spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
        clearOutput();
        outputText("Zenni notices your attention and turns to face you. Six independently colored eyes regard you beneath two heavy, backswept horns. Her short black hair bears teal and magenta streaks, pointed ears jut through it, and a pair of small fangs flashes when she smiles. There are two pairs of humanoid arms, with five clawed fingers on each hand. She is barefoot, each human-shaped foot ending in five toes with dark curved nails.\n\n");
        if (isPerfected()) {
            outputText("Her former laboratory coat is nowhere in sight. Dark brown scales overlap in segmented plates across her chest and abdomen. Beyond them, irregular patches of emerald, blue, fuchsia, purple and near-black scales cover her limbs, changing texture as well as color from one region to the next. The scales flow into the rich, dark tones of her face and torso.\n\n");
            outputText("The red and gold feathers of her two enormous phoenix wings burn with heat and light. Short ridges trace her back, flowing into a massive scorpion tail. The segmented length arches behind her, ending in an oversized hooked stinger. She takes care not to touch anything with its tip.\n\n");
            outputText("The four rare lineages have taken hold at last: dragon armor, sphinx-refined perception, siren-refined senses and voice, and the manticore-derived venom glands in her scorpion tail. Yet the wings, six eyes, horns, four arms and fangs were hers long before this final change.\n\n");
        } else {
            outputText("Her skin is deep brown. A few small, differently colored graft marks interrupt it near her shoulders, arms, hips and thighs. She wears a white laboratory coat, tailored with four sleeves and a split back around her wings, over a fitted black underlayer. The coat is well kept, though its hems have clearly been altered more than once. Her fingers and bare toes are otherwise human in shape, apart from their black-purple claws.\n\n");
            outputText("Two full-sized phoenix wings spread from her back in orange, crimson and gold, bright enough to light the workshop. The feathers shimmer as she settles them close to her laboratory coat.\n\n");
            outputText("She sees you comparing her to a sketch of the perfected form. \"I know, the coat has a lot to compete with. But I am keeping it until I stop needing to rebuild myself every other week.\" Her lower hands tug at the sleeves. \"Possibly afterward, too. It's a good coat.\"\n\n");
        }
        menu();
        addButton(0,"Talk",talkMenu);
        addButton(1,"Back",atCamp ? campVisit : returnToMain);
    }

    private function returnToMain():void {
        if (atCamp) { campVisit(); return; }
        clearOutput();
        outputText("Zenni closes her notebook and looks up. \"Anything else? I've put the dangerous instruments away. Well, most of them.\"\n\n");
        mainMenu();
    }

    private function talkMenu():void {
        clearOutput();
        outputText("Zenni pushes a stool toward you and closes her notebook. \"All right. What's on your mind?\" She catches herself reaching for her pen and puts it down again.\n\n");
        talkOptions();
    }
    private function talkOptions():void {
        menu();
        addButton(0,"Family",talkFamily);
        addButton(1,"Her principles",talkEthics);
        addButton(2,"Her ambitions",talkPurpose);
        addButton(3,"Her work",talkExperiments);
        addButton(4,"Six eyes",talkSixEyes);
        addButton(5,"Her survival",talkSurvival);
        addButton(6,"Rare lineages",talkLineages);
        addButton(7,"The laboratory",talkLaboratory);
        addButton(8,"Your biology",talkPlayerBiology);
        addButton(9,"Trust",talkTrust);
        addButton(10,"A small story",talkAnecdote);
        addButton(11,"Field observations",talkFieldObservations);
        addButton(12,"Her appearance",lookAtZenni);
        addButton(13,"About Zenni",talkAboutHerself);
        addButton(14,"Back",returnToMain);
    }
    /** Preserve four separate readings for each topic across save/load. */
    private function nextTalkPage(topic:int):int {
        var next:int = int(flags[topic]) % 4;
        flags[topic] = (next + 1) % 4;
        return next;
    }
    private function talkFollowup(topic:int, followups:Array):Boolean {
        var next:int = nextTalkPage(topic);
        if (next == 0) return false;
        clearOutput();
        outputText(String(followups[next - 1]));
        talkOptions();
        return true;
    }
    private function showLineagePage():void {
        var position:int = nextTalkPage(kFLAGS.ZENNI_TALK_LINEAGES);
        clearOutput();
        var texts:Array = [
            "Zenni slides the first sketch toward you: a True Dragon in flight. \"These are the ones who make me nervous,\" she admits. \"Not because they are dangerous. Everything on this table is dangerous. Because people sell the name so cheaply.\" She points at a note beneath the wing. \"A lesser drake is extraordinary in its own right, but it is not the inheritance I need.\" She glances up. \"If you ever find a willing donor, promise me you'll ask before you start explaining my experiments.\"\n\n",
            "The next drawing shows a sphinx with its forelegs folded beneath it. Zenni rests two fingers on the page. \"I love the way they think. It isn't simply intelligence. They take the world apart by asking questions.\" She smirks. \"Which, yes, does make me feel rather seen.\" She taps a line marking the eyes. \"Their senses and their minds are equally remarkable. Even a very convincing winged lion would not have the same lineage.\"\n\n",
            "Zenni lifts a page covered in curves like the lines of a song. \"Sirens. A body that can turn a breath into something that reaches another living creature before a hand ever touches them.\" She lets out a quiet note, then stops herself. \"I am not going to experiment on your hearing over tea. I've done enough of that to myself.\" She tilts her head. \"Do you think a voice can be beautiful and frightening at the same time?\"\n\n",
            "The last sheet carries the outline of a manticore, its thick tail curling over its back. \"I have found old tracks and ordinary venom,\" Zenni says. \"Neither is a true specimen. I have never been fortunate enough to meet a living manticore willing to help.\" She draws a finger along the stinger in the sketch. \"Their toxins and their ability to survive them are the important parts. I keep thinking about that.\" She slides the page toward you. \"Tell me what you notice first.\"\n\n"
        ];
        outputText(String(texts[position]));
        if (flags[DRAGON]>0 && position==0) outputText("She touches the True Dragon notation already filed in her records. \"You've helped me answer part of this one. I haven't forgotten.\"\n\n");
        if (flags[SPHINX]>0 && position==1) outputText("Her lower hand rests protectively on the sealed sphinx sample. \"I never expected to hold a verified one.\"\n\n");
        if (flags[SIREN]>0 && position==2) outputText("She smiles at a sample safely labeled with your name. \"No more guessing. This one is real.\"\n\n");
        if (flags[MANTICORE]>0 && position==3) outputText("She checks the container holding her completed specimen. \"I waited years for this. You helped me make it possible.\"\n\n");
        talkOptions();
    }

    /** Four save-persistent family conversations. The first two name what happened. */
    private function talkFamily():void {
        var page:int = nextTalkPage(kFLAGS.ZENNI_TALK_FAMILY);
        clearOutput();
        switch (page) {
        case 0:
            outputText("You ask Zenni about the Harpy Queen. Her pen stops moving. \"She locked me away. Said a creature with my wings ought to belong to her court, as if I were a prize she'd won. She wanted me to fly when she ordered it, fight when she ordered it, and thank her for the privilege.\" Zenni sets the pen down. \"I refused. She called that ingratitude. I call it being a person.\"\n\n");
            break;
        case 1:
            outputText("When you mention Phoenix Tower, Zenni's expression hardens. \"They promised me answers about my phoenix blood. Instead they restrained me and tested how much damage I could survive. And when my body came back, they wanted to do it again.\" One of her lower hands closes around the edge of the desk. \"They wrote down every result. They never once asked how it felt.\"\n\n");
            break;
        case 2:
            outputText("Zenni looks between the two old marks on a map. \"The Harpy Queen wanted to own me. The people in Phoenix Tower wanted to understand me without caring whether I suffered for it. They were different sorts of cruelty, but neither of them treated me like family.\" She folds the map. \"That's why my rules about consent are not up for debate. I know what happens when somebody decides a useful body matters more than the person living in it.\"\n\n");
            break;
        default:
            outputText("You ask who Zenni would call family now. She takes a moment before answering. \"Someone who stays when there's nothing to gain. Someone who asks before touching my work, or me.\" Her wings settle quietly behind her. \"I've met a few people like that. Not many.\" She glances your way. \"I'd like to believe there could be more.\"\n\n");
            break;
        }
        talkOptions();
    }

    private function talkAboutHerself():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_SELF, [
                "Zenni tilts her head when you ask what she did before settling in the cliffs. \"I repaired surveying instruments for a caravan. For a while.\" She puts her pen down. \"They didn't mind the extra hands until one of the extra hands took a clock apart while it was still ticking. I did fix it.\" She watches your face. \"Eventually.\"\n\n",
                "You ask what she does on the rare days she puts away her tools. Zenni looks toward the window. \"I read. I cook, badly. Sometimes I watch the sun set and try to resist making notes about the light.\" She smiles. \"And sometimes someone reminds me to eat. Which is useful, because I am terrible at remembering.\"\n\n",
                "When you ask if she ever regrets changing herself, Zenni looks down at her four hands. \"Some mornings? I regret ruining three good coats before I learned to sew four sleeves.\" She smiles briefly, then turns her palms up. \"I made choices. They weren't all clever. But I remember why I made them.\" After a pause she adds, \"Do you ever feel like the person who started a journey and the person finishing it are strangers?\"\n\n"
        ])) return;
        clearOutput();
        outputText("\"Me? That's a fairly broad question.\" Zenni rubs the back of her neck. \"I grew up taking things apart. Clocks, locks, a perfectly good kettle. I was much better at opening them than putting them back together.\"\n\n");
        outputText("She smiles, then looks toward the jars lining the wall. \"Living things taught me to be more careful. You can't simply put every piece back and expect it to be all right. I still make mistakes, of course. I just try very hard not to make the same one twice.\"\n\n");
        outputText("\"And I talk too much when I'm nervous. You may have noticed.\" She gives you a sideways glance. \"Was there something in particular you wanted to ask?\"\n\n");
        talkOptions();
    }
    private function talkEthics():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_ETHICS, [
                "You mention the sealed doors downstairs. Zenni goes to the wall and pulls down a handwritten chart. \"Containment isn't secrecy. It's making certain my problems stay mine.\" She follows one valve on the diagram with a claw. \"When I build something that could spread, I start by assuming it will try. Which is very rude of my inventions, but there we are.\"\n\n",
                "Zenni notices you eyeing a row of glass vessels. \"Those are tissue cultures. No awareness, no thoughts, no little people floating in jars.\" She sounds more tired than amused. \"I know how it looks. That's why I label everything and keep the records.\" She folds her lower arms. \"I'd rather explain myself twenty times than make one person reasonably afraid I might experiment on them.\"\n\n",
                "You ask where she draws the line when a discovery could save lives. Zenni takes her time. \"I might risk myself. I might ask someone to help after telling them exactly what I know and what I don't. But I won't make a stranger into my material.\" Her six eyes settle on yours. \"I could live a very long time with a brilliant result. I couldn't live comfortably with that choice.\"\n\n"
        ])) return;
        clearOutput();
        outputText("\"People hear 'experiments' and start imagining locked rooms.\" Zenni's mouth tightens. \"I understand why. Some researchers have earned that reputation.\"\n\n");
        outputText("She opens a ledger, showing pages of observations and signed agreements. \"If someone can understand what I'm asking, they get to say no. A useful discovery doesn't change that. I work with suitable animals, tissue I've grown without consciousness, and myself. I won't use a person who hasn't freely agreed.\"\n\n");
        outputText("She closes the book. \"That's not a claim that every choice I make is perfect. It's a line I intend to keep.\"\n\n");
        if (flags[APPROACH] == 1) outputText("She glances at the fresh safety checklist. \"I kept your notes. They're good notes. Nobody tells me to slow down very often, and fewer people help once they've said it.\"\n\n");
        else if (flags[APPROACH] == 2) outputText("She raises a finger. \"For the record, I appreciate that you trust me to push further. That doesn't make someone else's consent negotiable. Not even for the most beautiful result.\"\n\n");
        talkOptions();
    }
    private function talkPurpose():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_PURPOSE, [
                "\"A complete biological system,\" Zenni says, then makes a face. \"That sounds cold when I say it like that. I mean something that can breathe underwater, stand in a storm, survive a wound and still laugh at a terrible joke.\" She opens her wings enough to shift the lamplight. \"I want those gifts to work together without tearing the body apart. Not an ornament. A life.\"\n\n",
                "You ask what she would do if her research finally stopped surprising her. Zenni stares at you. \"What an awful thought.\" She laughs, but doesn't quite look away. \"Maybe I'd build a better place for the people who don't fit anywhere. Or take a holiday. I hear people do those.\" Her lower right hand reaches for a notebook before she catches it. \"I would probably bring a notebook.\"\n\n",
                "Zenni is tracing flight patterns on scrap paper when you return to the question of perfection. \"There is no final version,\" she says. \"Even now, I wake up and learn that some muscle wants to move differently.\" She tests a wing, then settles it again. \"Perfection isn't never changing. Perhaps it's surviving the change well enough to decide what comes next.\"\n\n"
        ])) return;
        clearOutput();
        outputText("\"Have you ever watched a creature do something that ought to be impossible?\" Zenni leans forward. \"A bird turning in a storm. A lizard growing back what it lost. I want to know how. More than that, I want to know whether those answers can work together.\"\n\n");
        outputText("She looks down at her hands. \"And yes, part of it is selfish. I've spent years changing myself. Sometimes I wonder if I'm pursuing an answer or just afraid to stop asking questions.\"\n\n");
        outputText("Then she laughs under her breath. \"That sounded terribly solemn. I promise I'm usually more irritating than tragic.\"\n\n");
        talkOptions();
    }
    private function talkExperiments():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_EXPERIMENTS, [
                "A little valve whistles from the next room. Zenni holds up one finger, adjusts it with a lower hand, and comes back. \"That is the problem with six separate sensory systems. They agree on very little.\" She shows you a sketch of nerves branching around the skull. \"If I let every eye shout at once, I get a headache. So I taught them to take turns.\" She laughs. \"Mostly.\"\n\n",
                "You ask about the strangest thing she has built. Zenni opens a drawer and produces a tiny copper bell. \"A device that warns me before something catches fire.\" She shakes it. Silence. \"It did work once. Then I realized it was ringing because the bell itself had caught fire.\" She slips it back into the drawer. \"Now I use two independent thermometers. Boring, reliable things. I rather like them.\"\n\n",
                "Zenni lays a piece of dark, layered scale on the table. \"Shedding without losing protection was difficult. A hard outer plate is useless if it cracks every time you breathe.\" She traces the flexible joins in a sample of plated hide. \"I borrowed the answer from creatures people don't usually call beautiful.\" She tilts her head. \"Have you ever watched an insect unfold its wings? Really watched?\"\n\n"
        ])) return;
        clearOutput();
        outputText("\"Here, look at this. No, not that one—the page under it.\" Zenni spreads a drawing across the table. \"Two organs can each work beautifully on their own and still fail when connected. Different blood pressure. Different signals. Different demands on the body.\"\n\n");
        outputText("She taps a note in the margin. \"Last week I solved one problem and created three more. The new gland works, but it keeps interfering with my breathing when I'm asleep.\"\n\n");
        outputText("She sees your expression and waves a hand. \"I'm fine. Mostly. I have a plan for it, and a backup plan for when the first plan catches fire.\"\n\n");
        talkOptions();
    }
    private function talkSixEyes():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_EYES, [
                "Zenni places six small lenses on the counter. \"The gold one is very good at distance. Red notices warmth. Blue catches tiny movements. Green sees details in things most people step over.\" She hesitates over the last two. \"The others notice the less ordinary things. I can explain that better with a demonstration, if you like.\"\n\n",
                "You ask which eye she trusts most. Zenni actually laughs. \"None of them on their own.\" Her upper pair follows a moth, while the lower pair stays on you. \"Each gives me part of the truth. If I rely on only one, I'll walk straight into a chair.\" She steps sideways to avoid one without looking. \"Well, not that chair.\"\n\n",
                "She catches you counting her eyes again. \"Six. I checked this morning.\" Zenni grins to show her fangs. \"The difficult part is expression. You can raise an eyebrow at someone. Try doing that with three pairs of eyes that disagree about whether you're annoyed.\" Her gold eye narrows while the pink one widens. \"See? Terribly unfair.\"\n\n"
        ])) return;
        clearOutput();
        outputText("You ask about the six eyes. Her upper red and gold pair narrow, the blue and green eyes beneath them stay trained on you, and the smaller violet and pink eyes at the edges of her face follow a drifting spark. All six blink at different times. \"Oh. Right. I keep forgetting people find that odd.\"\n\n");
        outputText("She pulls a scrap of paper toward you and draws six circles. \"They don't all do the same thing. One pair reads movement, another helps with things you can't normally see, and the others... well, they have their own tasks. The hard part wasn't growing them. It was learning not to stare at absolutely everything.\"\n\n");
        outputText("A small chime sounds from the opposite bench. All six eyes turn toward it. She catches herself. \"There. Exactly like that. I was supposed to be listening to you. Sorry.\"\n\n");
        talkOptions();
    }
    private function talkSurvival():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_SURVIVAL, [
                "You ask whether rebuilding a body feels like healing. Zenni grows still. \"Not exactly.\" She traces the rim of a cup. \"Healing is a wound closing while you're there to feel it. The other thing is... waking up after a very long silence, knowing you were gone.\" She sets the cup down. \"I make preparations because I want to keep living. Not because I enjoy dying.\"\n\n",
                "Zenni points at the reinforced door. \"People assume I'm careless because I take risks. Look around. Every door opens from both sides. Every seal has a manual release.\" She glances back. \"I learned some of that the hard way. I'd prefer you learn it by looking at the diagrams rather than repeating my mistakes.\"\n\n",
                "You ask if she ever gets frightened. \"Of course.\" Zenni answers before you finish. \"Not necessarily of death. Of losing the things I was trying to protect. A name I meant to remember. A friend who thinks I left on purpose.\" One of her hands fiddles with a folded ribbon. \"That's why I write letters. You can read a letter twice when your memory is uncertain.\"\n\n"
        ])) return;
        clearOutput();
        if (flags[REVEAL] == 0) {
            outputText("You ask about the scars on the inside of her wrists. Zenni folds her hands, considering an answer.\n\n");
            outputText("\"I've had more than one very bad accident. Some of them were my own doing. I'm a good researcher, I think, but the sort of good that occasionally discovers a new reason to reinforce a ceiling.\" She smiles faintly. \"I prepare for failure. Quite thoroughly. I'd prefer not to explain the more private parts of that preparation yet, if you don't mind.\"\n\n");
        } else {
            outputText("Zenni traces a small circle against the workbench. \"My body isn't an illusion. I eat, breathe, sleep, heal. If it dies, it dies.\" She pauses, making sure you understand the distinction.\n\n");
            outputText("\"There's an anchor for what makes me me. If the worst happens, I return to it while another living body is grown. Not a walking corpse. A new body that works as it should. I keep other precautions as well. That's why a defeat doesn't frighten me the way it once would.\" She looks at you. \"Losing a body still hurts. I'd rather not do it for a demonstration.\"\n\n");
        }
        talkOptions();
    }
    private function talkLineages():void {
        showLineagePage();
    }
    private function talkLaboratory():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_LAB, [
                "Zenni brings you to a window overlooking a lower chamber. \"The round tables used to stand in the upper lab. I moved them after a particularly lively experiment knocked one through a wall.\" She notices your expression. \"No one was inside the wall. It was a very empty wall.\" She points toward a new support beam. \"Much better construction now.\"\n\n",
                "You ask why she chose these cliffs. \"Stone that stays cool. Wind I can vent without troubling a village. A path almost nobody takes.\" She taps the copper grille beside the stairs. \"And there were old foundations already here. I didn't build those. Whoever did knew more about supporting heavy ceilings than I did at first.\"\n\n",
                "At your question about the locked cabinets, Zenni starts counting off their contents on her fingers. \"Glassware, unstable compounds, more glassware, one box of very embarrassing early notes.\" She grimaces. \"The notes are the real reason for the locks. Some of my first ideas were appalling.\" Then she glances at you. \"Not cruel. Just scientifically dreadful.\"\n\n"
        ])) return;
        clearOutput();
        outputText("You glance around at the benches and ask how long she's been here. Zenni counts silently on her fingers, frowns, and starts over.\n\n");
        outputText("\"Longer than the ventilation system has been working properly. I built that twice. The first one carried the smell of disinfectant straight into my sleeping room, which was an efficient way to wake up, but unpleasant.\" She points toward an old copper pipe. \"Now it vents through the cliff. Mostly.\"\n\n");
        outputText("She stops beside a table of neatly lined notes. \"The lower chambers are shielded. Everything dangerous has a cutoff, including anything that can hurt me. There are no locked cages of people down there. I'd show you the records if you wanted to read them. They're dull, but that's rather the point.\"\n\n");
        talkOptions();
    }
    private function talkPlayerBiology():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_PLAYER, [
                "Zenni catches herself staring at your hands. \"Sorry. I'm comparing how you use them when you think nobody is looking.\" She moves a pencil across the table. \"Here. Try picking that up with your eyes closed.\" When you do, she looks delighted. \"See? You adapt without deciding to. Bodies are wonderfully stubborn like that.\"\n\n",
                "You ask what she would study if you offered to help. \"How you feel first,\" Zenni says immediately. \"Then what you can do. I don't want a list of abilities that leaves out the person using them.\" She realizes she is leaning too close and backs away. \"I can be patient. I know that surprises people.\"\n\n",
                "Zenni opens a notebook, then closes it again. \"I keep wanting to ask you a dozen questions at once. Did the change hurt? What took longest to learn? Do you miss something you used to have?\" She sighs. \"Pick whichever you want to answer. Or none. I'm very good at filling awkward silences myself.\"\n\n"
        ])) return;
        clearOutput();
        outputText("Zenni looks at you with sudden attention, then notices her own expression and deliberately relaxes.\n\n");
        outputText("\"May I ask something about your physiology? You don't have to answer, and I'm not going to come at you with a needle. I'd simply like to know what changes you've experienced, and whether they were comfortable.\" She hesitates. \"I know. Not a normal question to ask somebody over tea.\"\n\n");
        if (flags[EMBER_INGESTED] > 0) outputText("\"And the traces from Ember... I wouldn't mistake that for an ordinary dragon. If you chose to share a little blood, I could learn an extraordinary amount. Only if you wanted to.\"\n\n");
        else if (player.isRace(Races.SPHINX) || player.isRace(Races.SIREN) || player.isRace(Races.MANTICORE)) outputText("She makes a note about your current form, then closes the book before you have to remind her. \"Right. Conversation first. Study later, with permission.\"\n\n");
        talkOptions();
    }
    private function talkTrust():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_TRUST, [
                "You ask what trust means to her. Zenni folds her upper arms. \"It means I don't have to watch the door whenever someone is behind me.\" Her lower hands go still. \"And that if I say something is dangerous, you believe I have a reason. You can ask for the reason. I would prefer that.\" She smiles. \"Blind agreement is only useful when assembling furniture.\"\n\n",
                "Zenni remembers an argument you had over a safety procedure. \"You were irritatingly right about the pressure valve.\" She presses her lips together. \"I think you enjoyed saying so.\" Then she adds, quieter, \"I appreciated that you stayed until we fixed it. People usually enjoy being right more than they enjoy doing the work.\"\n\n",
                "She watches you for a while before speaking. \"I don't want to keep you here. I know you have other places to go.\" Zenni looks down at the journal in her lap. \"But if you do come back, I'll have tea. And possibly an entire list of discoveries. I'll try to keep the list short.\" A beat passes. \"I make no promises.\"\n\n"
        ])) return;
        clearOutput();
        if (flags[FOLLOWER] > 0) {
            outputText("You ask if she regrets agreeing to travel with you. Zenni glances at her neatly packed bag, then shakes her head.\n\n");
            outputText("\"Not once. I've had accidents, and I've had disappointments, but I haven't had many people who stick around after hearing me explain what went wrong. You did.\" She looks away, smiling. \"Besides, you're rather difficult to be bored around. That's not a complaint.\"\n\n");
        } else {
            outputText("Zenni considers the question carefully. \"Trust doesn't arrive all at once, does it? You could bring me every specimen in the world and still be someone I wouldn't feel safe around.\"\n\n");
            outputText("\"So far, though... you listen. You ask before reaching for things. And you came back. That counts for quite a lot.\" She catches herself being earnest and turns to straighten a jar that was already straight.\n\n");
        }
        talkOptions();
    }
    private function talkAnecdote():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_STORY, [
                "\"Once I tried to teach a small clockwork lizard to retrieve dropped tools,\" Zenni says. \"It learned to collect shiny objects instead.\" She checks beneath the bench and produces a teaspoon. \"I still find things it hid. I'd be angry, but it never took anything that wasn't already lying on the floor.\"\n\n",
                "Zenni looks at the ceiling when you ask for another story. \"I mistook a pile of moss for a sleeping creature during an expedition. Spent forty minutes trying not to startle it.\" She laughs at herself. \"Then the real creature walked past and stole my lunch.\" She tilts her head. \"I do miss that lunch.\"\n\n",
                "\"The first time I tried my new wings indoors, I forgot about the light fixtures.\" Zenni gently touches a bent brass hook above the workbench. \"Nothing caught fire. For once.\" Her smile turns sly. \"I'm not telling you how I got down. That memory is between me and a very patient ladder.\"\n\n"
        ])) return;
        clearOutput();
        outputText("Zenni holds up a finger. \"I once designed a little clockwork assistant to remind me when to eat. Lovely thing. Four legs, brass shell, bright little eyes.\"\n\n");
        outputText("\"It worked. Perfectly. Every six hours it found me, climbed the nearest table, and rang a bell until I stopped what I was doing.\" She looks rueful. \"Then I forgot to tell it what to do after I'd eaten. It followed me for three days ringing the bell. I finally had to hide in the bath.\"\n\n");
        outputText("She lifts a wooden box from under the table. Something inside gives a tiny metallic chime. Zenni sets it down again very gently. \"We're still negotiating.\"\n\n");
        talkOptions();
    }
    private function talkFieldObservations():void {
        if (talkFollowup(kFLAGS.ZENNI_TALK_FIELD, [
                "Zenni flips to a page stained with mud. \"A beast I expected to be aggressive turned and defended something behind it instead. A nest, perhaps. I backed away.\" Her eyes lift to you. \"Not every threat wants a fight. Sometimes we just walk where we were not invited.\"\n\n",
                "\"I've been collecting sounds,\" Zenni admits. \"Not voices. Wingbeats, rain on stone, the way a large creature breathes when it sleeps.\" Her four hands rearrange the little tuning forks on the table. \"You learn a great deal when you stop looking for something to cut open.\"\n\n",
                "Zenni points at a sketch of your route. \"You were right about the narrow path. The cliff wind changes direction there.\" She pauses. \"I was wrong. Please treasure this moment. It may never happen again.\" Her amusement fades into a thoughtful smile. \"It's easier to be wrong when someone helps you find the better answer.\"\n\n"
        ])) return;
        clearOutput();
        outputText("You ask what she notices when you travel together. Zenni lifts a notebook from the table, then stops before opening it. \"I can tell you what I see. Writing anything personal down is another question. Is that all right?\"\n\n");
        if (player.isRace(Races.DRAGON,3)) {
            outputText("She tilts her head and studies the line of your shoulders rather than reaching out. \"Ancient dragons carry themselves differently. Even standing still, you're balancing a lot of strength. I'd love to know what that feels like from the inside.\"\n\n");
        } else if (player.isRace(Races.SPHINX)) {
            outputText("\"There it is again,\" she says, smiling. \"That expression. Like you've already considered three answers and decided not to give me any of them. I was going to ask about your balance, actually. The riddles can wait.\"\n\n");
        } else if (player.isRace(Races.SIREN)) {
            outputText("Zenni glances toward the ceiling as if checking how sound travels through the stone. \"Your voice has a resonance mine doesn't. No, don't sing on command. I only meant that I noticed.\" She scratches a note, hesitates, and tears off the page. \"I'll ask before I record anything.\"\n\n");
        } else if (player.isRace(Races.MANTICORE)) {
            outputText("Her gaze follows the movement of your tail. \"That venom system is beautifully arranged. Sorry. I know you're not a collection of organs. It just... I spent so long trying to work that part out.\" She looks you in the eye again. \"How is it to live with?\"\n\n");
        } else {
            outputText("\"You adapt faster than you give yourself credit for,\" she says. \"Not your body, necessarily. You. I've seen you walk into situations that would send most people running and still think to ask a question.\" She considers the notebook in her hand. \"I should write that down. No, actually, I'd rather remember it.\"\n\n");
        }
        if (flags[FOLLOWER]>0) outputText("She closes the book and slips it back into her pocket. \"Being out there with you has taught me more than another month behind that bench. Including how much I still don't know.\"\n\n");
        if (isPerfected()) outputText("A small ripple moves through the base of her wings. \"I have to learn my own changes as well. Perhaps we can compare notes sometime. Not tonight, though. The last time I started talking about tendons after supper it became morning.\"\n\n");
        talkOptions();
    }

    private function researchMenu():void {
        clearOutput();
        if (isPerfected()) {
            outputText("Zenni turns a page in her notebook, careful not to tear the paper with a new claw. \"The systems finally cooperate. Not every moment is comfortable, but the changes have settled. I'm learning to move properly again.\"\n\n");
            outputText("\"It's strange. I spent years thinking about what might happen if I succeeded. I'd imagined some grand revelation. Instead, I've got a dozen adjustments left to make and a headache from the new eyes.\" She grins. \"Which, I suppose, is exactly what success ought to look like. More things to learn.\"\n\n");
        } else {
            outputText("Zenni brings over four sketches. \"True Dragon, Sphinx, Siren, Manticore. I've been looking for verifiable material from each lineage for years. Not a bone with a merchant's story attached. Something I can prove.\"\n\n");
            if (hasAllSamples()) outputText("Zenni places all four sealed samples beneath the lamp. \"Everything is finally here.\" She folds her lower hands tightly together. \"I could start the final integration now. I want you to see it. But only when we're both ready.\"\n\n");
            else outputText("She pauses over the sketches you have already helped her complete. \"I have the framework, the wings, the eyes and the limbs. The dragon armor, sphinx perception, siren refinement of my senses and voice, and manticore venom system are the last integrations. I know it's slow. I won't rush the last step.\"\n\n");
            outputText("<b>Research:</b> " + sampleStatus() + "\n\n");
        }
        menu(); addButton(0,"Samples",sampleMenu);
        addButton(1,"Precautions",cautiousResearch).hint("Encourage strict containment and carefully repeatable work.");
        addButton(2,"Ambition",boldResearch).hint("Encourage Zenni to take calculated risks with her own experiments.");
        if (canBeginIntegration()) addButton(3,"Final Integration",prepareFinalIntegration);
        addButton(4,"Back",returnToMain);
    }
    private function cautiousResearch():void {
        flags[APPROACH] = 1;
        clearOutput();
        outputText("You suggest that she take her time and prioritize safeguards before attempting anything drastic. Zenni starts to object, stops, and glances at the burn marks on a nearby workbench.\n\n");
        outputText("\"You might have a point. A very inconvenient point. I don't suppose you'd like to help me check the seals on the outer chamber?\" Her smile returns as she reaches for a checklist. \"I made the checklist after the last incident. It was an excellent incident for producing checklists.\"\n\n");
        menu(); addButton(0,"Help her",researchMenu);
    }
    private function boldResearch():void {
        flags[APPROACH] = 2;
        clearOutput();
        outputText("You ask whether she's been holding back out of habit rather than necessity. Zenni stares at you, then lets out a delighted, slightly disbelieving laugh.\n\n");
        outputText("\"Now that's a dangerous question. A useful one, but dangerous.\" She taps the emergency latch on the chamber door. \"I'll take the risks that are mine to take. You don't get volunteered, and neither does anybody else. Within those limits... yes. Let's see what we can learn.\"\n\n");
        menu(); addButton(0,"Discuss further",researchMenu);
    }

    private function sampleMenu():void {
        clearOutput();
        outputText("Zenni sets four labeled trays on the table. She checks the seals, counts the filled recesses twice, and looks up. \"The names matter: True Dragon, Sphinx, Siren, Manticore. Not close relatives, not an interesting resemblance. The genuine thing.\"\n\n");
        outputText("\"A legitimate mutagenic specimen would work. So would a small blood sample from a living donor whose lineage actually matches. With their permission, of course. Not every clawed creature is a dragon, and ordinary venom isn't a complete mutagen.\"\n\n");
        outputText("<b>Accepted specimens:</b> " + sampleStatus() + "\n\n");
        menu();
        if (flags[DRAGON] > 0 && flags[DRAGON_SPECIAL] == 0 && flags[EMBER_INGESTED] > 0) addButton(0,"Ember's Trace",offerEmberUpgrade).hint("Share a new consenting sample of the blood that carries Ember's unique signature. The True Dragon slot is already complete.");
        else if (flags[DRAGON] == 0 && flags[EMBER_INGESTED] > 0) addButton(0,"Ember's Blood", donateEmberBlood).hint("Offer blood carrying the True Dragon sample from Ember you previously drank.");
        else if (flags[DRAGON] == 0 && player.isRace(Races.DRAGON,3)) addButton(0,"Dragon Blood",donateAncientDragon).hint("Offer your own blood as an Ancient Dragon donor; this does not grant Ember's special lineage upgrade.");
        else addButtonDisabled(0,"True Dragon", flags[DRAGON]>0?"Already verified.":"Zenni needs verified True Dragon material. A history of drinking Ember's blood qualifies.");
        if (flags[SPHINX] == 0 && player.isRace(Races.SPHINX)) addButton(1,"Sphinx Blood", donateSphinx);
        else addButtonDisabled(1,"Sphinx",flags[SPHINX]>0?"Already verified.":"Requires a genuine sphinx donor.");
        if (flags[SIREN] == 0 && player.isRace(Races.SIREN)) addButton(2,"Siren Blood", donateSiren);
        else addButtonDisabled(2,"Siren",flags[SIREN]>0?"Already verified.":"Requires a genuine siren donor.");
        if (flags[MANTICORE] == 0 && player.isRace(Races.MANTICORE)) addButton(3,"Manticore Blood",donateManticore);
        else if (flags[MANTICORE] == 0 && player.hasItem(consumables.MANTICV,1)) addButton(3,"Venom Study", examineManticoreVenom).hint("A manticore venom vial can be examined, but is not a complete mutagenic specimen.");
        else addButtonDisabled(3,"Manticore",flags[MANTICORE]>0?"Already verified.":"A genuine manticore donor or confirmed transforming material is required.");
        addButton(4,"Back",returnToMain);
        addButton(5,"Mutagenics",mutagenMenu).hint("Offer a genuine transformative specimen instead of blood from a donor.");
        if (canBeginIntegration()) addButton(6,"Final Integration",prepareFinalIntegration);
    }
    private function sampleStatus():String {
        return "Dragon " + (flags[DRAGON]>0?"verified":"missing") + ", Sphinx " + (flags[SPHINX]>0?"verified":"missing") + ", Siren " + (flags[SIREN]>0?"verified":"missing") + ", Manticore " + (flags[MANTICORE]>0?"verified":"missing") + ".";
    }
    private function donateAncientDragon():void {
        if (flags[DRAGON]>0 || !player.isRace(Races.DRAGON,3)) {sampleMenu();return;}
        acceptSample(DRAGON,"True Dragon");
    }
    private function offerEmberUpgrade():void {
        if (flags[DRAGON] == 0 || flags[DRAGON_SPECIAL] > 0 || flags[EMBER_INGESTED] == 0) { sampleMenu(); return; }
        flags[DRAGON_SPECIAL] = 1;
        clearOutput();
        outputText("Zenni studies the second blood sample in silence. Then her hand stops over the lens. \"Oh. That's new. Not a stronger version of what you gave me. It's a different signature altogether.\"\n\n");
        outputText("She turns to a set of sealed schematics on the opposite table. \"There was one part of the breath gland I couldn't explain. Now I can. Ember's blood did something very particular when it passed through you. If you're sure I may use it, I can make that final correction without disturbing the work we've already finished.\"\n\n");
        outputText("With your permission she seals the sample in a narrow crystal tube, already making notes. \"You came back with an answer I didn't even know I could still ask for. Thank you.\"\n\n");
        menu(); addButton(0,"Continue",returnToMain);
    }
    private function donateEmberBlood():void {
        if (flags[EMBER_INGESTED] == 0 || flags[DRAGON]>0) { sampleMenu(); return; }
        flags[DRAGON_SPECIAL] = 1;
        acceptSample(DRAGON,"True Dragon");
    }
    private function donateSphinx():void {
        if (!player.isRace(Races.SPHINX) || flags[SPHINX]>0) { sampleMenu(); return; }
        acceptSample(SPHINX,"Sphinx");
    }
    private function donateSiren():void {
        if (!player.isRace(Races.SIREN) || flags[SIREN]>0) { sampleMenu(); return; }
        acceptSample(SIREN,"Siren");
    }
    private function donateManticore():void {
        if (!player.isRace(Races.MANTICORE) || flags[MANTICORE]>0) {sampleMenu();return;}
        acceptSample(MANTICORE,"Manticore");
    }
    private function examineManticoreVenom():void {
        mutagenMenu();
    }
    private function mutagenMenu():void {
        clearOutput();
        outputText("Zenni looks between your belongings and the four padded trays. \"Transformative agents are another matter. Some mixtures really do carry the needed inheritance. I can separate the relevant part, but the extraction uses the whole sample. I won't claim an ordinary potion is a true dragon's blood.\"\n\n");
        menu();
        if (flags[SPHINX]==0 && player.hasItem(consumables.ENIGMANIUM,1)) addButton(0,"Enigmanium",giveSphinxMutagen);
        else addButtonDisabled(0,"Enigmanium",flags[SPHINX]>0?"Sphinx source already verified.":"Requires Enigmanium carrying a Sphinx lineage.");
        if (flags[SIREN]==0 && player.hasItem(consumables.AQUSEED,1)) addButton(1,"Aqua Seed",giveSirenMutagen);
        else addButtonDisabled(1,"Aqua Seed",flags[SIREN]>0?"Siren source already verified.":"Requires an aqua seed with a viable Siren lineage.");
        if (flags[MANTICORE]==0 && player.hasItem(consumables.MANTICV,1)) addButton(2,"MantiVen",giveManticoreMutagen);
        else addButtonDisabled(2,"MantiVen",flags[MANTICORE]>0?"Manticore source already verified.":"Requires transformative manticore venom.");
        addButton(4,"Back",sampleMenu);
    }
    private function giveSphinxMutagen():void {
        if (flags[SPHINX]>0 || !player.hasItem(consumables.ENIGMANIUM,1)) {mutagenMenu();return;}
        player.consumeItem(consumables.ENIGMANIUM,1);
        acceptMutagen(SPHINX,"Sphinx");
    }
    private function giveSirenMutagen():void {
        if (flags[SIREN]>0 || !player.hasItem(consumables.AQUSEED,1)) {mutagenMenu();return;}
        player.consumeItem(consumables.AQUSEED,1);
        acceptMutagen(SIREN,"Siren");
    }
    private function giveManticoreMutagen():void {
        if (flags[MANTICORE]>0 || !player.hasItem(consumables.MANTICV,1)) {mutagenMenu();return;}
        player.consumeItem(consumables.MANTICV,1);
        acceptMutagen(MANTICORE,"Manticore");
    }
    private function acceptMutagen(slot:int, label:String):void {
        flags[slot]=1;
        clearOutput();
        outputText("Zenni transfers the specimen beneath a glass separator. Several tense minutes pass before the colors settle into distinct bands. Her face changes when she sees them. \"There. That's not an imitation. It's a workable " + label + " inheritance.\"\n\n");
        outputText("\"You have no idea how often I've heard those words from merchants who couldn't tell a blood sample from dyed water. Sorry. I'm just... thank you.\"\n\n");
        finishSample();
    }
    private function acceptSample(slot:int, label:String):void {
        if (flags[slot]>0) { sampleMenu(); return; }
        flags[slot]=1;
        clearOutput();
        outputText("Zenni prepares a sterile needle, asks one last time for your permission, and takes no more than she needs. The wound is dressed before she even looks through the lens.\n\n");
        outputText("\"Hold on. That's...\" She leans closer, then pushes back hard enough to roll her chair into the bench. \"It's real. " + label + ". I can trace the signatures all the way through.\" She pauses. \"Would you mind terribly if I stared at this for another minute?\"\n\n");
        finishSample();
    }
    private function finishSample():void {
        if (canBeginIntegration()) {
            outputText("Zenni lines up the four sealed vessels and goes completely quiet. \"They're all real,\" she says at last. \"I thought I would shout. Apparently I am capable of being speechless.\" Her smile comes slowly. \"Would you stay for the final integration? I'd rather not do this one alone?\"\n\n");
        } else if (flags[SHOP] == 0) flags[SHOP] = 1;
        menu();
        addButton(0,"Continue",returnToMain);
        if (canBeginIntegration()) addButton(1,"Prepare",prepareFinalIntegration);
    }

    private function prepareFinalIntegration():void {
        if (!canBeginIntegration()) { researchMenu(); return; }
        spriteSelect(SpriteDb.s_zenniPrototype);
        clearOutput();
        outputText("Four sealed cultures wait on the laboratory bench. Zenni stands beside them in her four-sleeved white coat, her fiery wings tucked carefully clear of the instruments. Her six eyes linger on a drawing of herself with armored scales and a long scorpion tail.\n\n");
        outputText("\"I can finally put the pieces together,\" she says. \"Not just feed them into the same body and hope they behave. Actually make them cooperate.\" Two hands grip the bench while the others check the chamber seals. \"I have wanted this for years. I still want a moment to be frightened.\"\n\n");
        menu();
        addButton(0,"What changes?",finalIntegrationChanges);
        addButton(1,"Is it safe?",finalIntegrationRisk);
        addButton(2,"Encourage her",finalIntegrationEncourage);
        addButton(3,"Begin",performFinalIntegration);
        addButton(14,"Not yet",returnToMain);
    }
    private function finalIntegrationChanges():void {
        clearOutput();
        outputText("Zenni traces each of four diagrams. \"Dragon armor over most of the body. Sphinx instincts to improve how my senses work together. A true scorpion tail with manticore-derived toxin glands, linked into my own circulation. The siren inheritance should give the six eyes and my voice much finer control.\"\n\n");
        outputText("She opens her wings and gives you an incredulous look. \"No, those aren't new. Nor are the four arms, the horns or the fangs. I put those in myself. I'd quite like to keep them.\"\n\n");
        menu();addButton(0,"Continue",prepareFinalIntegration);
    }
    private function finalIntegrationRisk():void {
        clearOutput();
        outputText("Zenni touches the pressure release beside the chamber. \"Dangerous? Yes. Uncontrolled? No. The pumps have independent cutoffs. The culture can be isolated. And if my body fails, I have preparations beyond this room.\"\n\n");
        outputText("For once she does not make a joke. \"I'm choosing this. I won't ask you to take the risk for me. Just... stay until I come out?\"\n\n");
        menu();addButton(0,"Continue",prepareFinalIntegration);
    }
    private function finalIntegrationEncourage():void {
        clearOutput();
        outputText("You tell Zenni that she has come too far to doubt all her careful work now. She blinks at you with six differently colored eyes, then laughs a little too loudly.\n\n");
        outputText("\"Right. Yes. Thank you.\" Her lower hands find the edges of the coat, smoothing them nervously. \"I might still want you to remind me of that when the chamber starts rattling.\"\n\n");
        menu();addButton(0,"Continue",prepareFinalIntegration);
    }
    private function performFinalIntegration():void {
        if (!canBeginIntegration()) { researchMenu(); return; }
        clearOutput();
        spriteSelect(SpriteDb.s_zenniPrototype);
        outputText("Zenni hangs her white coat on a hook, checks every lock herself, and steps into the chamber. Beyond the glass, four vessels empty into interwoven channels. The pumps thrum; her phoenix wings fold close as the inner lights brighten.\n\n");
        outputText("The first changes are not beautiful. Her muscles tense; the machinery shivers. New plates push against the surface of her dark skin, growing into irregular green, blue, pink, violet and black scales. Deep umber armor forms across her chest and belly. Her six eyes blink in succession as her perception sharpens, while behind her a ridged tail lengthens and bends upward into an enormous scorpion stinger. The four arms remain exactly where they were.\n\n");
        outputText("For a long time she does nothing but breathe. Then six mismatched eyes open and follow six different points in the room. Her wings flare and the final seals begin to release.\n\n");
        menu();
        addButton(0,"Open chamber",completeFinalIntegration);
    }
    private function completeFinalIntegration():void {
        if (!canBeginIntegration()) { returnToMain(); return; }
        clearOutput();
        flags[INTEGRATED] = 1;
        flags[SHOP] = 2;
        spriteSelect(SpriteDb.s_zenniPerfected);
        outputText("Zenni steps out of the chamber on two bare, human-shaped, scaled feet with five clawed toes each. Her magnificent phoenix wings remain familiar, but the coat is gone, replaced by an interlocking hide.\n\n");
        outputText("Zenni looks down at her arms, then over one shoulder at the new tail. The stinger lifts, wobbles, and almost catches the doorframe. \"Oh! Noted. Wider doors.\" She tries to laugh, catches her breath, and looks back at you.\n\n");
        outputText("\"It worked.\" Her expression softens. \"All these years, and you're here to see it. Thank you. I know that isn't a very scientific thing to say.\" A pause. \"Will you stay for tea? I promise not to modify the kettle.\"\n\n");
        outputText("\"I thought I would feel finished,\" she says, looking down at her hands as if they belong to someone she is meeting for the first time. \"Instead I feel... awake in a different way. I can hear the water in the old pipes and the blood moving under these scales. I know exactly where that stinger is, even when I am not looking at it. All those years I spent drawing diagrams, and I never understood that the smallest parts would matter so much.\"\n\n");
        outputText("Her expression changes, becoming serious. \"The Queen would look at this and see a weapon she could command. The people in Phoenix Tower would see another chance to put me on a table. I want them to be wrong. I didn't go through all of that to become a better thing for somebody else to use. I did it so I could decide what to do with the life I have.\"\n\n");
        outputText("She glances toward the growth ward. \"Seraphine will ask for a dozen measurements. Vespera will pretend not to worry. Ember will ask whether she can touch the scales, and Frostwhisper will tell all of us to be careful. That's my family. Not because I built them, but because they have chosen to be here. I want enough time to see what they make of themselves. And I want them to know I can be wrong.\"\n\n");
        outputText("Finally, she looks back at you. \"You helped when you could have walked away. You let me choose, even when the choice frightened me. There are things I still cannot protect against. There will always be another question, another mistake, another terrible day. But I get to meet those days as myself. I don't know how to thank you for that except to keep being here.\" Her smile returns, smaller and more certain. \"And perhaps to make tea before I start another experiment.\"\n\n");
        menu();addButton(0,"Look at Zenni",lookAtZenni);addButton(1,"Continue",returnToMain);
    }

    private function journal():void {
        clearOutput();
        outputText("The notebook lies open to a page headed <b>Four Paths</b>. Beside the title Zenni has drawn a little star, crossed it out, and tried again.\n\n");
        outputText("Four living threads against the night,\nA scale, a riddle, song, and bite.\nNot stolen blood, nor borrowed pain,\nBut trust enough to try again.\n\n");
        outputText("At the bottom she has written, in much smaller letters: \"Remember to thank anyone who actually helps. More than once.\"\n\n");
        menu(); addButton(0,"Close",returnToMain);
    }

    private function shopMenu():void {
        clearOutput();
        outputText("Zenni opens a narrow cabinet behind her bench. \"Some of these are terribly useful. Some are terribly useful provided you read the label first. That's the difference between a gift and a very awkward afternoon.\"\n\n");
        outputText("You have <b>"+player.gems+" gems</b>.\n\n");
        menu();
        if (player.gems>=150) addButton(0,"Healing Draft",function():void { buyItem(consumables.L_DRAFT,150); });
        else addButtonDisabled(0,"Healing Draft","150 gems needed.");
        if (player.gems>=300) addButton(1,"Purity Peach",function():void { buyItem(consumables.PURPEAC,300); });
        else addButtonDisabled(1,"Purity Peach","300 gems needed.");
        if (flags[SHOP]>0 && player.gems>=500) addButton(2,"Vitality",function():void { buyItem(consumables.VITAL_T,500); });
        else addButtonDisabled(2,"Vitality",flags[SHOP]>0?"500 gems needed.":"Zenni has not prepared this stock yet.");
        if (isPerfected() && player.gems>=900) addButton(3,"Spring Water",function():void { buyItem(consumables.S_WATER,900); });
        else addButtonDisabled(3,"Spring Water",isPerfected()?"900 gems needed.":"This stock is not yet available.");
        if (flags[SPHINX]>0 && player.gems>=750) addButton(5,"Enigmanium",function():void { buyItem(consumables.ENIGMANIUM,750); });
        else addButtonDisabled(5,"Enigmanium","A verified Sphinx lineage and 750 gems are needed.");
        if (flags[SIREN]>0 && player.gems>=600) addButton(6,"Aqua Seed",function():void { buyItem(consumables.AQUSEED,600); });
        else addButtonDisabled(6,"Aqua Seed","A verified Siren lineage and 600 gems are needed.");
        if (flags[MANTICORE]>0 && player.gems>=950) addButton(7,"MantiVen",function():void { buyItem(consumables.MANTICV,950); });
        else addButtonDisabled(7,"MantiVen","A verified Manticore lineage and 950 gems are needed.");
        addButton(4,"Leave",returnToMain);
    }
    private function buyItem(item:*, cost:int):void {
        if (player.gems < cost) { shopMenu(); return; }
        player.gems -= cost;
        clearOutput(); outputText("Zenni wraps the purchase carefully. \"All yours. Oh, and mind the stopper. I tested the bottle, but you shouldn't have to test your patience as well.\"\n\n");
        inventory.takeItem(item,shopMenu);
    }
    public function startDebugCombat():void {
        sleepAmbushCombat = false;
        clearOutput();
        spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
        outputText("Zenni draws her claws from their sheath and takes up a practiced stance. \"Ready?\"\n\n");
        startCombat(new ZenniBoss());
    }
    private function trainingMenu():void {
        clearOutput();
        outputText("Zenni moves a stool aside, then clears a second one. \"The lower chamber is reinforced. Please don't ask how many attempts it took to learn that the upstairs isn't.\"\n\n");
        if (flags[BETRAYED]>0) { betrayedEntrance(); return; }
        outputText("\"If we spar, I stop as soon as you're down. And I'll patch you up. I'm not interested in losing the only person who's taken the trouble to listen.\"\n\n");
        menu(); addButton(0,"Spar",startSpar); addButton(1,"Back",returnToMain);
    }
    private function startSpar():void {
        sleepAmbushCombat = false;
        if (flags[BETRAYED] > 0) { startBetrayalCombat(); return; }
        clearOutput(); outputText("Zenni draws a slow breath. Her claws flex once; her smaller second pair of arms opens beneath the first with a soft click of newly set joints. \"Tell me if you need to stop. I'm going to take you seriously.\"\n\n");
        startCombat(new ZenniBoss());
    }
    public function afterVictory():void {
        CoC.instance.inCombat = false;
        player.clearStatuses(false);
        statScreenRefresh();
        var awakenedAtCamp:Boolean = sleepAmbushCombat;
        sleepAmbushCombat = false;
        clearOutput();
        if (flags[BETRAYED]>0) {
            if (awakenedAtCamp) {
                outputText("Zenni staggers back from your bedroll. Her wings flare, and then she is gone into the dark before you can follow. The torn bedding and the heat left in the air are proof that you weren't dreaming.\n\n");
                outputText("Whatever happens next, you won't be getting any more sleep tonight.\n\n");
            } else outputText("Zenni drops to one knee. Her body is hurt badly, but she looks up with a flat, furious stare. \"You can break this one. It won't change what you did.\" A concealed mechanism carries her away before you can close in.\n\n");
        } else outputText("Zenni sits against the padded wall and wipes blood from the corner of her mouth. Then she laughs. \"Oh, that was good. Did you see that last turn? I nearly caught you.\" She holds up one hand. \"Give me a minute. I promise I can still stand.\"\n\n");
        menu(); addButton(0,"Continue",awakenedAtCamp ? SceneLib.camp.doCamp : (flags[BETRAYED]>0 ? explorer.done : enterLab));
    }
    public function afterDefeat():void {
        CoC.instance.inCombat = false;
        var fromNightAmbush:Boolean = sleepAmbushCombat;
        sleepAmbushCombat = false;
        player.clearStatuses(false);
        statScreenRefresh();
        clearOutput();
        // Real, post-betrayal combat is lethal. Sparring and pre-betrayal
        // encounters deliberately retain their original nonlethal outcome.
        if (flags[BETRAYED]>0) {
            outputText(fromNightAmbush ?
                "You try to push yourself up from the ruined bedding, but your strength gives out. Zenni stands over you, her wings still shedding sparks from the attack.\n\n" :
                "You hit the floor hard enough to lose your breath. When you try to rise, one of Zenni's claws pins your weapon to the ground. Her wings cast the room in red and gold.\n\n");
            outputText("For a moment she just stares at you. Her hands are shaking. Then she starts to laugh, once, and the sound breaks halfway through.\n\n");
            outputText("\"I told you what they did to me. The Queen. The Tower. I actually thought you understood.\" Her voice catches, and she swallows hard. \"I let you close. I thought I had a friend.\"\n\n");
            outputText("She crouches beside you, all six eyes fixed on your face. \"But I can fix that. I know how to grow a body. I only need one sample, and I can take that from you now. After I kill you, I'll make another you. A clone.\" Her jaw tightens. \"And I'll teach that one how to be a better friend. Someone who doesn't do this to me.\"\n\n");
            outputText("Then something in her expression gives way. Hate, grief, and the terrible certainty that she has already decided.\n\n");
            if (isPerfected()) {
                outputText("Every system in her body answers at once. Six different eyes flare with their own deadly light. Her scorpion stinger floods its channels with venom, a storm of unstable elements tears through the air, and a piercing note rises beneath the scream of her fire. All four claws strike as " + (fromNightAmbush ? "the campsite" : "the chamber") + " fills with acid, lightning, frost, and flame. Her wings close around the storm and give it nowhere else to go.\n\n");
            } else {
                outputText("Every weapon she has built into herself answers at once. Six differently colored eyes lock on you while her four claws move in a blur. Venom and engineered corrosives ignite beneath a hammering resonance from her throat. Her blazing wings spread, then snap forward, feeding a white-hot inferno that consumes even " + (fromNightAmbush ? "the remains of your bedding" : "the instruments scattered around you") + ".\n\n");
            }
            outputText("It is far more than a finishing blow. Your last sight is Zenni standing in the middle of that impossible light, crying as she forces still more power into it. When the light fades, there is nothing left of you to bury. Not even ash.\n\n");
            outputText("Zenni stays where she is for a long time. At last she wipes her face with the back of one hand and whispers to " + (fromNightAmbush ? "the ruined camp" : "the empty room") + ", \"I'll get it right this time. I have to.\"\n\n");
            doNext(EventParser.gameOver); return;
        }
        player.HP = player.maxHP();
        outputText("You wake on a clean cot under a soft lamp, every wound dressed. Zenni sits nearby with her hands clasped too tightly around a cup.\n\n\"You're awake. Good. I stopped when you fell. I wasn't sure you believed me when I said I'd help afterward.\" She gives you the cup. \"Water. Just water. I'm allowed to make ordinary things sometimes.\"\n\n");
        menu(); addButton(0,"Get up",enterLab);
    }
    private function labProgress():String {
        var done:int = 0;
        if (flags[ARCHIVE]>0) done++;
        if (flags[GROWTH]>0) done++;
        if (flags[CONTAIN]>0) done++;
        if (flags[RESONANCE]>0) done++;
        if (flags[WORKSHOP]>0) done++;
        if (flags[PRESSURE]>0) done++;
        return String(done) + " of 6 investigations complete";
    }
    private function lowerLab():void {
        spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
        clearOutput();
        outputText("A narrow iron stair descends beneath the main benches. Beyond a pair of heavy doors, the air turns cool and clean. Copper pipes follow the ceiling and hand-lettered arrows point toward the wards. At one turn someone has drawn a miserable little face beside an old claw mark.\n\n");
        outputText("Zenni checks the pressure gauge above the stair. \"Everything opens from the inside. If an alarm sounds, take the illuminated route back up. And don't worry about the old scorch marks. They were educational.\"\n\n");
        outputText("You have examined " + labProgress() + ". The lower chambers branch in several directions.\n\n");
        menu();
        addButton(0,"Archives",lowerArchives);
        addButton(1,"Growth Ward",growthWard);
        addButton(2,"Containment",containmentRoom);
        addButton(3,"Resonance",resonanceChamber);
        addButton(4,"Workshop",machineWorkshop);
        addButton(5,"Maintenance",maintenanceTunnels);
        addButton(6,"Observation",observationGallery);
        addButton(7,"Safeguards",askVault);
        addButton(8,"Training Arena",trainingMenu);
        addButton(9,"Upstairs",returnToMain);
    }
    private function lowerArchives():void {
        clearOutput();
        outputText("Shelves of oilcloth ledgers line a cold, dry vault. Every vessel and preserved specimen has a matching record: where it came from, what it was intended to do, and whether anything went wrong. A whole cabinet is labeled 'Mistakes Worth Keeping'.\n\n");
        outputText("Zenni pulls one of the folders free. \"Oh, this one. I spent a month blaming the copper until I discovered I'd measured the wrong side of the pump. If I burn these notes, I'll make the same mistake in five years.\"\n\n");
        if(flags[ARCHIVE]>0) outputText("The annotated circulation drawings are spread out beside a list of corrections. You've already traced the flaw that nearly ruined the first system.\n\n");
        menu();
        if(flags[ARCHIVE]==0) addButton(0,"Trace design",archiveTrace).hint("Compare the diagrams and work out why the first pump failed.");
        else addButton(0,"Read notes",archiveAfter);
        addButton(1,"Consent ledger",consentLedger);
        addButton(2,"Old letters",oldLetters);
        addButton(3,"Back",lowerLab);
    }
    private function archiveTrace():void {
        clearOutput();
        outputText("Three circulation drawings lie side by side. In the first, a pair of copper tubes cross above a fragile reservoir; in the second, someone has scribbled a frantic correction across the page.\n\n");
        outputText("Zenni hands you a ruler. \"I know what went wrong. I want to know whether you can spot it without me shouting the answer.\"\n\nWhat was the fault?\n\n");
        menu();
        addButton(0,"Reversed flow",archiveWrong);
        addButton(1,"Wrong scale",archiveSolve);
        addButton(2,"Missing valve",archiveWrong);
        addButton(3,"Put away",lowerArchives);
    }
    private function archiveWrong():void {
        clearOutput();
        outputText("Zenni squints at the drawing. \"No, look at the marks along the margin. The arrow is right, and there's a valve under the annotation. I did manage to install one of those.\" She pushes the middle sheet closer. \"Try again?\"\n\n");
        menu();addButton(0,"Examine marks",archiveTrace);addButton(1,"Leave it",lowerArchives);
    }
    private function archiveSolve():void {
        flags[ARCHIVE]=1;
        clearOutput();
        outputText("You point out that one set of measurements is in finger-widths and the other in inches. The second drawing corrects the scale by almost a third.\n\n");
        outputText("Zenni goes quiet, then bursts out laughing. \"Yes! Oh, I hate that you found it so quickly. Not you personally. You're wonderful. The error, however, can rot.\" She adds your observation to the margin in a different color.\n\n");
        outputText("The corrected design is now available for the maintenance system.\n\n");
        menu();addButton(0,"Back",lowerArchives);addButton(1,"Maintenance",maintenanceTunnels);
    }
    private function archiveAfter():void {
        clearOutput();outputText("With the measurements corrected, the old diagram makes sense. Zenni has clipped your notes to the front. \"Leave them there, please. I rather like having proof I wasn't the only person capable of noticing.\"\n\n");
        menu();addButton(0,"Back",lowerArchives);
    }
    private function consentLedger():void {
        clearOutput();
        outputText("The ledger separates donated samples from grown tissues. The former have signed agreements and precise limits; the latter have records documenting their deliberately absent higher neural structures. A few entries are marked 'refused' and are crossed out without further use.\n\n");
        outputText("Zenni sees you looking. \"Someone said no. That was the end of it. I didn't like losing the opportunity, but I liked the alternative considerably less.\" She closes the book gently.\n\n");
        menu();addButton(0,"Back",lowerArchives);
    }
    private function oldLetters():void {
        clearOutput();
        outputText("In a shallow drawer you find letters exchanged with a clockmaker, two frustrated glassblowers and an apothecary who repeatedly asks Zenni to stop ordering corks in groups of seven. None seem aware of the full scale of her research.\n\n");
        outputText("Zenni reaches for one envelope and stops. \"I was going to say they're boring, but that's not quite true. They're from people who kept writing back. It matters.\" She folds the letter and replaces it.\n\n");
        menu();addButton(0,"Back",lowerArchives);
    }
    private function growthWard():void {
        clearOutput();
        outputText("Four glass vessels rest in a sterile room, their contents supported by branching scaffolds. The active culture resembles pale muscle threaded through a lattice. It has no head, senses, or capacity for awareness; a row of diagnostic instruments continuously checks that nothing unexpected has developed.\n\n");
        outputText("Zenni taps a gauge. \"Tissue, not a person. But that's something I have to demonstrate, not something you should take on faith. Here. Check the monitors with me.\"\n\n");
        if(flags[GROWTH]>0) outputText("The inspection record now bears both your initials, and the culture is stable.\n\n");
        menu();
        if(flags[GROWTH]==0) addButton(0,"Check monitors",growthAudit);
        else addButton(0,"Check growth",growthRecheck);
        addButton(1,"Inspect scaffolds",inspectScaffolds);
        addButton(2,"Back",lowerLab);
    }
    private function growthAudit():void {
        clearOutput();
        outputText("The primary gauge reads steady, but a second instrument records a gradual temperature rise near the rear seal. A thin bead of moisture collects under its brass fitting.\n\nZenni waits for your assessment. \"Do we open the vessel, shut it down, or check the cooling line?\"\n\n");
        menu();
        addButton(0,"Check coolant",growthSolve);
        addButton(1,"Open vessel",growthWrong);
        addButton(2,"Shut it down",growthWrong);
        addButton(3,"Step away",growthWard);
    }
    private function growthWrong():void {
        clearOutput();outputText("Zenni holds up a hand. \"We can stop it, yes, but I'd rather not ruin a stable culture until we know the cause. And opening a warm, sterile vessel isn't a decision I like making twice. The cooling line is still accessible.\"\n\n");
        menu();addButton(0,"Look again",growthAudit);addButton(1,"Leave it",growthWard);
    }
    private function growthSolve():void {
        flags[GROWTH]=1;
        clearOutput();
        outputText("You follow the narrow coolant pipe and find a blocked return filter. Once the obstruction is cleared, the bead of moisture dries and the temperature starts to fall. No living specimen had to be disturbed.\n\n");
        outputText("Zenni looks pleased in a quiet, relieved way. \"Thank you. I'd prepared for the worst when the answer was a dirty filter. That's a good sort of embarrassment.\" She writes up the inspection and signs your name beside hers.\n\n");
        menu();addButton(0,"Back",growthWard);
    }
    private function growthRecheck():void {
        clearOutput();outputText("The replacement filter hums softly and the cultures remain stable. Zenni points to the temperature line. \"See? Boring. I never appreciated boring so much until I learned what the opposite costs.\"\n\n");
        menu();addButton(0,"Back",growthWard);
    }
    private function inspectScaffolds():void {
        clearOutput();outputText("The frameworks are ingenious: flexible meshes keep each tissue segment supported while independent nutrient tubes prevent a single leak from spreading. Beside the nearest vessel hangs a drawing of a complicated new joint, its hinges carefully erased and redrawn.\n\n");
        outputText("\"That one's mine,\" Zenni says. She flexes her lower left hand, listening to the tiny clicks beneath its altered tendons. \"I haven't got the tendons quite right yet. The work never does seem to end.\"\n\n");
        menu();addButton(0,"Back",growthWard);
    }
    private function containmentRoom():void {
        clearOutput();
        outputText("A reinforced chamber occupies the eastern end of the floor. Three release levers sit on the outside of the airlock, and matching handles are visible within. Blackened patches on one wall are numbered and dated. A stout red handle beside the entry is labeled EXIT FIRST.\n\n");
        outputText("Zenni folds her arms. \"Yes, those scorch marks are mine. Yes, every door opens from inside. I'd rather demonstrate it than ask you to believe me.\"\n\n");
        menu();
        if(flags[CONTAIN]==0) addButton(0,"Test releases",containmentTest);
        else addButton(0,"Review seals",containmentReview);
        addButton(1,"Old scorch marks",containmentScars);
        addButton(2,"Spar here",trainingMenu);
        addButton(3,"Back",lowerLab);
    }
    private function containmentTest():void {
        clearOutput();
        outputText("A warning bell rings once as Zenni closes the safety shutters. Through the thick glass you can see three independent releases: a hand crank, a pressure latch and a lever connected to the exit stair. One gauge is still elevated.\n\n");
        outputText("\"What order?\" she asks. \"I'd like the answer before we put pressure behind the shutters.\"\n\n");
        menu();addButton(0,"Vent then open",containmentSolve);addButton(1,"Open immediately",containmentWrong);addButton(2,"Lock inner hatch",containmentWrong);addButton(3,"Back",containmentRoom);
    }
    private function containmentWrong():void {
        clearOutput();outputText("Zenni shakes her head. \"That traps the pressure—or somebody inside. The exit can't depend on a person outside being quick enough. Try looking at the upper gauge.\"\n\n");
        menu();addButton(0,"Recheck",containmentTest);addButton(1,"Stop",containmentRoom);
    }
    private function containmentSolve():void {
        flags[CONTAIN]=1;
        clearOutput();outputText("You open the vent first. The gauge sinks to zero, the inner handle remains free, and the exit shutter rolls up without catching. The sequence takes only seconds.\n\n");
        outputText("Zenni resets the bell and smiles. \"Good. That's the order. When something goes wrong, nobody should need me standing here to let them out.\" She hangs a second copy of the instructions beside the door.\n\n");
        menu();addButton(0,"Back",containmentRoom);
    }
    private function containmentReview():void {
        clearOutput();outputText("The vents, shutters and release handles respond in the correct order. Zenni leaves the exit latch within easy reach and lets you test it once more. \"I'd prefer to be certain twice.\"\n\n");
        menu();addButton(0,"Back",containmentRoom);
    }
    private function containmentScars():void {
        clearOutput();outputText("The oldest burns are high on the wall, far above where most people could reach. A claw-shaped impression sits in the stone below them. Zenni traces a date with her fingertip, but not the wound.\n\n");
        outputText("\"I rebuilt this room after that one.\" Her voice is subdued. \"I remember the heat. Not much else. That's enough to remind me where the door ought to be.\"\n\n");
        menu();addButton(0,"Back",containmentRoom);
    }
    private function resonanceChamber():void {
        clearOutput();
        outputText("The western chamber is paneled with porous stone. Brass tuning forks rise from the floor around an empty central plinth. Colored glass plates hang on insulated pivots; their edges quiver at the sound of your steps.\n\n");
        outputText("\"The dangerous part of a voice isn't always how loud it is,\" Zenni explains, touching her throat. \"Sometimes it's what the sound agrees with. We test that here. Without test subjects.\"\n\n");
        if(flags[RESONANCE]>0) outputText("The tuning array is now aligned. A soft hum follows your movement through the room.\n\n");
        menu();
        if(flags[RESONANCE]==0) addButton(0,"Tune forks",resonanceTest);
        else addButton(0,"Hear tuning",resonanceAfter);
        addButton(1,"Listen to room",resonanceListen);
        addButton(2,"Back",lowerLab);
    }
    private function resonanceTest():void {
        clearOutput();outputText("Three forks hum at different pitches. A blue glass disc shivers wildly whenever the high fork sounds, while the lower two barely disturb it.\n\nZenni folds her upper hands behind her back, while the lower pair stays clear of the instruments. \"If you wanted the glass intact, which note would you isolate first?\"\n\n");
        menu();addButton(0,"High pitch",resonanceSolve);addButton(1,"Low pitch",resonanceWrong);addButton(2,"Middle note",resonanceWrong);addButton(3,"Back",resonanceChamber);
    }
    private function resonanceWrong():void {
        clearOutput();outputText("The blue glass rattles sharply. Zenni catches it before it can strike the frame. \"Not that one. Listen to the plate, not to me. It's answering one of the forks.\"\n\n");
        menu();addButton(0,"Try again",resonanceTest);addButton(1,"Stop",resonanceChamber);
    }
    private function resonanceSolve():void {
        flags[RESONANCE]=1;
        clearOutput();outputText("You silence the highest fork and the blue disc settles. The remaining two notes beat together in an unexpectedly gentle rhythm.\n\n");
        outputText("Zenni watches the plate, then you. \"Exactly. A sound can split stone if you let it find the right weakness. Or you can choose not to.\" Her wings shift. \"I wish I'd learned that before the first version of this room.\"\n\n");
        menu();addButton(0,"Back",resonanceChamber);
    }
    private function resonanceAfter():void {
        clearOutput();outputText("Zenni sings a quiet note. It catches briefly in the lowest fork, then fades. The glass stays still. She gives you a delighted look. \"There. Not every sound needs to break something.\"\n\n");
        menu();addButton(0,"Back",resonanceChamber);
    }
    private function resonanceListen():void {
        clearOutput();outputText("You wait in silence. Beneath the sounds of machinery you hear water in the rocks and a distant hollow note traveling along the ventilation pipes. Zenni tilts all six eyes toward the ceiling.\n\n");
        outputText("\"I can hear the coolant pumps from here. Before you ask, yes, I could sleep upstairs. I just happen to prefer knowing when a valve is going to fail.\"\n\n");
        menu();addButton(0,"Back",resonanceChamber);
    }
    private function machineWorkshop():void {
        clearOutput();
        outputText("Half-finished apparatus crowds a bench beneath a generous row of lamps. A clockwork assistant, not much larger than a loaf of bread, stands on four brass legs holding a dinner bell. It stares at Zenni with blank glass eyes.\n\n");
        outputText("\"That thing used to follow me around until I ate. Then it forgot how to stop. I'm teaching it to count properly.\" Zenni looks at the crowded bench. \"Would you care to help?\"\n\n");
        menu();
        if(flags[WORKSHOP]==0) addButton(0,"Repair assistant",workshopRepair);
        else addButton(0,"Meet assistant",workshopAssistant);
        addButton(1,"Spare parts",workshopParts);
        if(flags[ARCHIVE]>0 && flags[PRESSURE]>0 && flags[WORKSHOP_GIFT]==0) addButton(2,"Assemble filter",assembleFilter);
        else addButtonDisabled(2,"Assemble filter",flags[WORKSHOP_GIFT]>0?"The replacement filter has already been fitted.":"Review the circulation archives and repair the pressure regulator first.");
        addButton(3,"Back",lowerLab);
    }
    private function workshopRepair():void {
        clearOutput();outputText("The little assistant raises its bell. A strip of punched brass beside its clockwork heart has three slots: SENSE, RING and REST. Its tiny legs twitch every time the bell rings.\n\n");
        outputText("Zenni holds a screwdriver out to you. \"What's the order? I know this looks absurd. It stopped being funny on the third day.\"\n\n");
        menu();addButton(0,"Sense, ring, rest",workshopSolve);addButton(1,"Ring, sense, rest",workshopWrong);addButton(2,"Sense, rest, ring",workshopWrong);addButton(3,"Back",machineWorkshop);
    }
    private function workshopWrong():void {
        clearOutput();outputText("The assistant gives an offended chime. Zenni catches the bell before it can ring again. \"I think we made it more enthusiastic. There's a reason I don't let it near the bedrooms anymore.\"\n\n");
        menu();addButton(0,"Try again",workshopRepair);addButton(1,"Leave it",machineWorkshop);
    }
    private function workshopSolve():void {
        flags[WORKSHOP]=1;
        clearOutput();outputText("You align the brass strip. The little assistant approaches, gives a single polite chime, and settles into a neat crouch. Zenni waits. Nothing else happens.\n\n");
        outputText("\"It stopped!\" Zenni nearly drops her tools. \"Do you know how long I've been sleeping with a bell under my pillow? No, actually, don't answer. This is a triumph.\" She lifts the machine into both hands. \"Thank you.\"\n\n");
        menu();addButton(0,"Back",machineWorkshop);
    }
    private function workshopAssistant():void {
        clearOutput();outputText("The clockwork creature walks in a tiny circle, rings once, then settles obediently. Zenni watches it with a fond smile. \"It's a better companion now that it understands silence. I could learn from it.\"\n\n");
        menu();addButton(0,"Back",machineWorkshop);
    }
    private function workshopParts():void {
        clearOutput();outputText("You sort copper gears, insulated thread and small glass lenses into labeled trays. Zenni shows you a fist-sized pump that can push water uphill using nothing but a counterweight and a sealed bladder.\n\n");
        outputText("\"I used to buy these things from a man who insisted on asking what they were for,\" she says. \"It was terribly awkward when I had to explain I wanted twelve of them inside my own chest.\"\n\n");
        menu();addButton(0,"Back",machineWorkshop);
    }
    private function assembleFilter():void {
        flags[WORKSHOP_GIFT]=1;
        clearOutput();outputText("Using the corrected archive sketch and the repaired pressure regulator, you help Zenni assemble a finer filtration cartridge. She bolts it into the growth ward's cooling loop. The gauge drops into its safest range.\n\n");
        outputText("\"You just saved me a week's work,\" she says, looking genuinely impressed. \"I was trying to solve both problems separately. Should have invited you downstairs sooner.\"\n\n");
        menu();addButton(0,"Back",machineWorkshop);
    }
    private function maintenanceTunnels():void {
        clearOutput();outputText("Narrow service passages wind under the laboratory, lit by glowstones in protective cages. You find a small stream of water running through a crack, a bank of hand-operated valves, and a pressure regulator with a restless needle.\n\n");
        outputText("\"That's the line that feeds both the growth ward and the cooling jacket around my test chamber,\" Zenni tells you. \"If it fails, everything shuts down. I don't fancy carrying forty buckets downstairs.\"\n\n");
        menu();
        if(flags[ARCHIVE]>0 && flags[PRESSURE]==0) addButton(0,"Fix regulator",pressureRepair);
        else if(flags[PRESSURE]>0) addButton(0,"Check repairs",pressureAfter);
        else addButtonDisabled(0,"Fix regulator","The pressure markings are unclear. The old circulation diagrams in the archives may explain them.");
        addButton(1,"Follow water",followWater);
        addButton(2,"Back",lowerLab);
    }
    private function pressureRepair():void {
        clearOutput();outputText("With the corrected measurements from the archive in mind, you turn the service dial a quarter revolution. The gauge settles. A distant series of pipes stops knocking against the rock.\n\n");
        outputText("Zenni wipes her four clawed hands on a rag and beams. \"Hear that? Nothing! There's a whole orchestra of silence down here. I could kiss that valve. I won't. It's filthy.\"\n\n");
        flags[PRESSURE]=1;
        menu();addButton(0,"Back",maintenanceTunnels);
    }
    private function pressureAfter():void {
        clearOutput();outputText("The gauges sit comfortably within their marked ranges. The repaired regulator is cool to the touch. \"It's held up,\" Zenni says. \"You did good work.\"\n\n");
        menu();addButton(0,"Back",maintenanceTunnels);
    }
    private function followWater():void {
        clearOutput();outputText("The stream disappears into a crack behind a sealed maintenance grate. A faint draft smells of moss and rain-soaked stone. A small plaque gives the year the channel was first surveyed—long before Zenni took possession of the cliff.\n\n");
        outputText("\"I didn't dig all this,\" she says. \"Found the old channels when I was looking for a place to build. I think somebody used this cliff for something else, years and years ago. I haven't gone poking into every crack. Yet.\"\n\n");
        menu();addButton(0,"Back",maintenanceTunnels);
    }
    private function observationGallery():void {
        clearOutput();outputText("A glass-fronted observation gallery overlooks the containment chamber. Its recording slate is covered with dates, notes on structural repairs and sketches of six-eyed faces with increasingly exaggerated expressions. There is also a small collection of pressed wildflowers.\n\n");
        outputText("Zenni follows your gaze. \"I used to sit here when I couldn't stand looking at the instruments anymore. You can see the stars through that vent on clear nights. Hardly a window, I know.\"\n\n");
        if(flags[ARCHIVE]>0 && flags[GROWTH]>0 && flags[CONTAIN]>0 && flags[RESONANCE]>0 && flags[WORKSHOP]>0 && flags[PRESSURE]>0) {
            outputText("She checks the six signed inspection entries and exhales. \"Everything's in better shape than when you first came down here. Would you sit with me for a moment? I think we earned it.\"\n\n");
        }
        menu();
        addButton(0,"Sit with her",galleryConversation);
        if(flags[ARCHIVE]>0 && flags[GROWTH]>0 && flags[CONTAIN]>0 && flags[RESONANCE]>0 && flags[WORKSHOP]>0 && flags[PRESSURE]>0 && flags[ARCHIVE_GIFT]==0) addButton(1,"Inspection gift",galleryGift);
        else if(flags[ARCHIVE_GIFT]==0) addButtonDisabled(1,"Inspection gift","Finish all six downstairs investigations together.");
        addButton(2,"Read field log",galleryLog);
        addButton(3,"Back",lowerLab);
    }
    private function galleryConversation():void {
        clearOutput();outputText("You take the two battered chairs near the glass. For a while Zenni says nothing at all. The equipment ticks softly behind the wall. At last she asks, \"Do you ever get tired of fixing things only to find something else needs fixing?\"\n\n");
        outputText("Before you can answer, she smiles. \"Sorry. That sounded miserable. What I mean is... it's easier when someone is willing to help. Even with the boring bits. Especially with those.\"\n\n");
        menu();addButton(0,"Back",observationGallery);
    }
    private function galleryLog():void {
        clearOutput();outputText("The field log records six ongoing projects. Circulation: " + (flags[ARCHIVE]>0?"corrected":"unresolved") + ". Growth ward: " + (flags[GROWTH]>0?"stable":"needs inspection") + ". Containment: " + (flags[CONTAIN]>0?"certified":"unchecked") + ". Resonance: " + (flags[RESONANCE]>0?"tuned":"unaligned") + ". Workshop: " + (flags[WORKSHOP]>0?"repaired":"unfinished") + ". Pressure: " + (flags[PRESSURE]>0?"restored":"unreliable") + ".\n\n");
        menu();addButton(0,"Back",observationGallery);
    }
    private function galleryGift():void {
        flags[ARCHIVE_GIFT]=1;
        clearOutput();outputText("Zenni collects the completed inspection records and ties them together with a red ribbon, then hesitates and swaps it for blue. \"That one's for dangerous things. Old habit.\"\n\n");
        outputText("She gives you a carefully corked vial of purified water. \"It's from the new filtration line. I don't have anything grander prepared, but I wanted to give you something that came out of all this work. Thank you for staying.\"\n\n");
        inventory.takeItem(consumables.S_WATER,observationGallery);
    }
    private function askVault():void {
        clearOutput();
        if (!isPerfected()) {
            outputText("Zenni stares at the shutters. \"That's another room, for another day. Not a dangerous secret. Well. Not a dangerous secret to you.\" She catches your expression. \"Oh, that sounded worse out loud, didn't it?\"\n\n");
        } else {
            flags[REVEAL]=1;
            outputText("Zenni is quiet a while. \"I've lost bodies before. The last thing I want is to pretend that makes losing one easy. A soul can be anchored somewhere safe, while a living body grows again. Real lungs, real blood, no corpse pretending to breathe.\"\n\n");
            outputText("\"I keep safeguards away from this laboratory. I won't tell you exactly where. You understand, I think. If the one I'm using is broken while I'm alive, I'll feel it return to me, and I can build another. There are other contingencies too. I would rather never have to use any of them.\"\n\n");
        }
        menu(); addButton(0,"Back",lowerLab);
    }
    public function campVisit():void {
        recoverPartyBodyAtCamp();
        atCamp = true;
        if (flags[FOLLOWER] == 0 || flags[BETRAYED] > 0) { atCamp = false; camp.campFollowers(); return; }
        spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
        clearOutput();
        outputText("At the edge of your camp, Zenni folds a phoenix wing away from a little desk made from two crates. With her lower hands she catches a falling inkpot, while an upper hand closes a book. \"Oh, there you are. Good timing. I was trying to decide whether that sound came from my equipment or the kettle.\"\n\n");
        outputText(isTraveling() ? "Her bag is packed for the next stretch of road. \"I'm still with you, of course. I just needed to check the seals.\"\n\n" : "She glances toward the path. \"I've got my kit ready if you want an extra pair of hands. Two pairs, strictly speaking.\"\n\n");
        menu();
        addButton(0,"Talk",talkMenu);
        addButton(1,"Travel together",teamMenu);
        addButton(2,"Field treatment",fieldTreatment);
        addButton(3,"Training",trainingMenu);
        addButton(4,"Equipment",shopMenu);
        addButton(5,"Visit Lab",enterLab);
        addButton(6,"Her condition",partyCondition);
        addButton(14,"Followers",camp.campFollowers);
    }
    private function partyCondition():void {
        initializePartyBody();
        clearOutput();
        outputText("Zenni examines a healing mark on her forearm. Her wounds knit steadily, even when she is resting.\n\n" +
                   "Health: " + Math.round(partyHP()) + "/" + Math.round(partyMaxHP()) +
                   ". Combat orders: " + (isManualCombat() ? "Manual" : "Automatic") + ".\n\n");
        menu(); addButton(0,"Back",campVisit);
    }

    private function companyMenu():void {
        clearOutput();
        if (flags[FOLLOWER] > 0) {
            outputText("Zenni glances up from checking the straps of her field bag. \"I meant what I said about coming along. I like being out there with you. It's not just the specimens.\" " + (isPerfected() ? "Her stinger curls away from you as she makes room on the bench.\n\n" : "She folds one white coat sleeve clear of a nearby candle and makes room on the bench.\n\n"));
            outputText(isTraveling() ? "\"If you need me to stay behind for a while, say so. I have notes to catch up on.\"\n\n" : "\"I've kept the kit packed. Want to make room for me with the others?\"\n\n");
        } else {
            outputText("Zenni listens to your suggestion that she travel with you. \"Properly? Not just a visit to the cliffs?\" She stares at the path for a moment, then looks at the four empty sample trays. \"I could actually see where these creatures live. Learn how they move. And help you, if something comes after us.\"\n\n");
            outputText("She takes a careful breath. \"There are experiments I must keep stable, but most can be tended between journeys. You've helped me enough that I'd trust you on the road.\"\n\n");
        }
        menu();
        if (flags[FOLLOWER] > 0) {
            addButton(0,"Travel together",teamMenu).hint("Ask Zenni to come along or stay at camp.");
            addButton(1,"Field treatment",fieldTreatment);
        } else if (flags[SPHINX]+flags[SIREN]+flags[DRAGON]+flags[MANTICORE]>=2)
            addButton(0,"Recruit Zenni",joinParty);
        else
            addButtonDisabled(0,"Recruit Zenni","Help her verify at least two rare lineages first.");
        addButton(14,"Back",returnToMain);
    }

    private function fieldTreatment():void {
        clearOutput();
        if (flags[FOLLOWER] <= 0 || flags[BETRAYED] > 0) { companyMenu(); return; }
        if (player.HP >= player.maxHP()) {
            outputText("Zenni checks you over, then puts away her clean bandages. \"You're all right. I could put one on for dramatic effect, but you'd probably just take it off.\"\n\n");
        } else {
            var amount:Number = Math.min(player.maxHP() - player.HP, Math.round(player.maxHP()*0.20));
            player.HP += amount;
            outputText("Zenni works with deliberate care, cleaning each wound before applying a cool, sharp-smelling salve. \"Tell me if it stings more than a little. I can alter the mixture.\" When she finishes, the pain has eased considerably.\n\n");
        }
        menu(); addButton(0,"Thank her",atCamp ? campVisit : companyMenu);
    }

    private function joinParty():void {
        initializePartyBody();
        if (flags[BETRAYED] > 0 || flags[SPHINX]+flags[SIREN]+flags[DRAGON]+flags[MANTICORE] < 2) { companyMenu(); return; }
        flags[FOLLOWER]=1;
        clearOutput();
        outputText("Zenni packs her notes, turns back for her spare gloves, then remembers she doesn't use gloves. \"Right. That's settled, then.\" She grins, showing her little fangs. \"You won't regret it. Well, you might regret how many questions I ask.\"\n\n");
        outputText("She moves her supplies to your camp, where she can join you on the road or tend to the laboratory while you travel.\n\n");
        menu(); addButton(0,"Travel together",teamMenu); addButton(1,"Later",returnToMain);
    }

    // Zenni travels alongside regular companions without occupying their slots.
    // The chosen combat mode remains saved when she returns to camp.
    private function toggleCombatMode():void {
        flags[kFLAGS.ZENNI_COMBAT_MODE] = isManualCombat() ? 0 : 1;
        teamMenu();
    }
    private function teamMenu():void {
        clearOutput();
        if (flags[FOLLOWER] == 0 || flags[BETRAYED] > 0) { companyMenu(); return; }
        if (isTraveling()) {
            outputText("Zenni kneels beside her field case, inspecting a row of sealed bottles. " +
                       "\"Everything is still where it belongs. More or less.\" " +
                       "She closes the lid with two hands while the other pair straightens her pack. " +
                       "\"I'm happy to keep traveling. If you'd rather I stay here for a while, just say so.\"\n\n");
        } else {
            outputText("Zenni glances toward the road, her wings shifting restlessly. " +
                       "\"I've packed my notes and medical supplies. I can come with you, if you'd like.\" " +
                       (isPerfected() ? "She pauses to make certain the scorpion stinger clears your shoulder. " : "She gathers the hem of her white coat, ensuring her wings clear your shoulder. ") +
                       "\"And I won't be borrowing anyone else's place. I make my own room.\"\n\n");
        }
        outputText("Combat orders: <b>" + (isManualCombat() ? "Manual" : "Automatic") + "</b>. You can change this at any time outside combat.\n\n");
        menu();
        if (isTraveling()) {
            addButton(0, "Stay at camp", setTeamPosition, 24).hint("Ask Zenni to remain at camp and maintain her laboratory.");
        } else {
            addButton(0, "Come along", setTeamPosition, 1).hint("Zenni accompanies you independently of your regular companions.");
        }
        addButton(1, isManualCombat() ? "Set Auto" : "Set Manual", toggleCombatMode)
            .hint(isManualCombat() ? "Let Zenni choose her own attack, protection, or healing each turn." :
                  "Choose Zenni's attack, healing, guarding, or experimental effects before the player's turn.");
        addButton(14,"Leave",atCamp ? campVisit : companyMenu);
    }

    private function setTeamPosition(which:int):void {
        if (flags[FOLLOWER] <= 0 || flags[BETRAYED] > 0) { companyMenu(); return; }
        clearLegacySlots();
        clearOutput();
        if (which == 24) {
            removeFromTeam();
            outputText("Zenni nods, her wings drooping for half a moment. \"I'll keep an eye on the instruments, then. Come and get me when you're ready.\" " +
                       "She brightens. \"Actually, that gives me time to finish something useful.\"\n\n");
        } else {
            flags[kFLAGS.ZENNI_TRAVELING] = 1;
            initializePartyBody();
            outputText("Zenni shoulders her field bag, checks her wings against the doorway, and falls into step beside you. " +
                       "\"Oh, good. I was beginning to think I'd have to go looking for trouble myself.\"\n\n");
        }
        menu(); addButton(0,"Continue",teamMenu);
    }
    public function discoverHollowStar():void {
        clearOutput();
        flags[STAR]=1;
        outputText("At the foot of an isolated cliff, a hairline opening gives way to a worked stair. The stone is old. The narrow copper vent laid beside it is not. Near the entrance lies a folded sheet of calculations signed 'Zenni' beneath a drawing of a six-pointed mark.\n\n");
        outputText("The stair descends toward a circular chamber. Someone has repurposed the ancient masonry with fresh metal braces, luminous glass, and a meticulous set of locks. The place is hidden with care, not forgotten.\n\n");
        hollowStarMenu();
    }
    private function hollowStarMenu():void {
        DungeonAbstractContent.inDungeon = false;
        recoverConcordanceOnReturn();
        menu(); addButton(0,"Inner chamber",innerSanctuary); addButton(1,"Containment annex",hollowAnnex).hint("Investigate the sealed lower passages beneath the sanctuary."); addButton(2,"Return",explorer.done);
    }

    /** Restore earned permanent rewards after loading earlier completed saves. */
    private function recoverConcordanceOnReturn():void {
        if (int(flags[kFLAGS.ZENNI_HOLLOW_STAGE]) < 12) return;
        if (player.hasKeyItem("Hollow Star Concordance") < 0)
            player.createKeyItem("Hollow Star Concordance", 0, 0, 0, 0);
        if (!player.statStore.hasBuff("HollowStarConcordance"))
            player.buff("HollowStarConcordance").withText("Hollow Star Concordance").addWis(15).addInt(15);
    }

    /** The four creations are people, not equipment or combat trophies. */
    private function daughtersMenu():void {
        spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
        clearOutput();
        outputText("Beyond the growth ward four chairs have been pulled into an untidy ring around a kettle. Someone has scrawled four names on a slate: Seraphine, Vespera, Ember, and Frostwhisper. Zenni pauses in the doorway.\n\n");
        outputText("\"I meant to make stable tissue, not daughters,\" she says softly. \"They began asking questions before I was ready with answers. I could have treated that as a fault. I chose not to. They get to decide who they become.\"\n\n");
        if (isPerfected()) outputText("Her heavy scorpion tail curls carefully around the chair legs. \"And yes, they have all made fun of the new tail. Fairly.\"\n\n");
        menu();
        addButton(0,"Seraphine",talkDaughter,0);
        addButton(1,"Vespera",talkDaughter,1);
        addButton(2,"Ember",talkDaughter,2);
        addButton(3,"Frostwhisper",talkDaughter,3);
        addButton(4,"Back",returnToMain);
    }
    private function talkDaughter(which:int):void {
        var pages:Array = [
            [
                "Seraphine sorts a heap of loose notes into meticulous stacks. Her pale wings shift without disturbing a single sheet. \"Zenni says the experiment was supposed to grow a living filter. She never expected it to ask for books,\" she says. \"I like the books. I like the quiet more.\"",
                "She shows you a diagram with a dozen careful corrections. \"I was afraid that disagreeing with her meant I was ungrateful. She listened, though. Then she changed the plan.\" Seraphine smiles. \"That made the lab feel like a home.\"",
                "Seraphine places a hand over the tiny pulse of light beneath her collar. \"I am made, not born. It does not make my choices smaller. Zenni never asks me to copy her mistakes. She asks me to notice them.\""
            ],
            [
                "Vespera is sitting sideways in a chair, studying a star map by lamplight. She folds it before you can read the notes in the margin. \"I keep to the hours when the workrooms are empty. No one tells me what to be in the dark.\"",
                "\"I used to test the locks,\" Vespera admits. \"Not because I wanted out. I wanted to know I could leave. Zenni took the keys off the hook and gave me my own set.\" She turns them once around a finger.",
                "Vespera looks toward the cliff door. \"If you find the old containment halls, don't trust a wall simply because it is standing. Those stones were built to keep something in, and they don't care who gets caught outside.\""
            ],
            [
                "Ember warms the kettle with one hand and watches you from behind a curtain of flame-colored hair. \"Before you ask, I didn't burn the workbench. That time.\" A grin pulls at her mouth. \"The trick is knowing when to stop.\"",
                "\"Mother wanted to teach me to control the heat,\" Ember says. \"I wanted her to teach me why it matters. Turns out she has been burned by enough people that she takes promises seriously.\" The fire in her palm dims to a spark.",
                "Ember catches a floating coal and closes her fist around it. \"If you help her finish the integration, remember she is still Zenni afterward. All the power in the world won't make her stop worrying about the people at this table.\""
            ],
            [
                "Frostwhisper is repairing a cracked cup with a seam of glittering ice. Her voice is low and measured. \"Careful. It is stronger than the ceramic now, but sudden heat will undo the join.\" She sets the cup down between you.",
                "\"Everyone thinks I am calm because I work in the cold,\" Frostwhisper says. \"It is the other way around. I learned patience so the cold would not hurt anyone. Zenni never made me ashamed of needing practice.\"",
                "Frostwhisper studies the condensation on the glass. \"An unstable lock will always insist that it is holding, right up to the moment it breaks. In the Hollow Star, listen for pressure changes. Not every silent mechanism is safe.\""
            ]
        ];
        var names:Array=["Seraphine","Vespera","Ember","Frostwhisper"];
        var keys:Array=[kFLAGS.ZENNI_DAUGHTER_SERAPHINE, kFLAGS.ZENNI_DAUGHTER_VESPERA, kFLAGS.ZENNI_DAUGHTER_EMBER, kFLAGS.ZENNI_DAUGHTER_FROSTWHISPER];
        var page:int = int(flags[int(keys[which])]) % 3;
        flags[int(keys[which])] = (page + 1) % 3;
        var portraits:Array = [SpriteDb.s_zenniSeraphine, SpriteDb.s_zenniVespera,
            SpriteDb.s_zenniEmber, SpriteDb.s_zenniFrostwhisper];
        spriteSelect(Class(portraits[which]));
        clearOutput();
        outputText(String(pages[which][page])+"\n\n");
        if (flags[BETRAYED]>0) outputText("The room is quiet; the argument with Zenni has changed things for everyone.\n\n");
        else if (isPerfected()) outputText(String(names[which])+" glances toward the corridor as a pair of phoenix wings brush the doorframe. \"She's still getting used to that tail,\" comes a fond observation.\n\n");
        menu(); addButton(0,"Talk again",talkDaughter,which); addButton(1,"The others",daughtersMenu); addButton(14,"Back",returnToMain);
    }

    private static const HOLLOW_ENCOUNTERS:Array = [
        "Ashen Antlerhound", "Gloamglass Harpy", "Mire-Eyed Gorgon", "Ironjaw Myconid", "Tidebone Leviathan",
        "Crowned Boneweaver", "Thunderbrood Chimera", "Lantern Vesperbat", "Frostbramble Colossus", "Star-Scarred Mirrorbeast"
    ];
    /** A standalone DungeonEngine-mapped containment annex: twelve connected chambers. */
    private function hollowAnnex():void {
        var stage:int = Math.max(0, Math.min(12, int(flags[kFLAGS.ZENNI_HOLLOW_STAGE])));
        hollowRoom(Math.min(stage, 11));
    }

    /** Called by the dungeon map and directional navigation. Cleared rooms remain accessible. */
    public function hollowRoom(index:int):void {
        var stage:int = Math.max(0, Math.min(12, int(flags[kFLAGS.ZENNI_HOLLOW_STAGE])));
        index = Math.max(0, Math.min(11, index));
        DungeonAbstractContent.inDungeon = true;
        DungeonAbstractContent.dungeonLoc = DungeonAbstractContent.DUNGEON_HOLLOW_STAR_01 + index;
        clearOutput();
        outputText("The Hollow Star's containment annex opens onto a maze of sealed, numbered chambers. Steel reinforcements cross the older masonry. Each chamber has its own pressure regulator and an emergency release, but many of the original mechanisms are still live.\n\n");
        if (index < 10) {
            outputText("CHAMBER " + (index + 1) + ": " + String(HOLLOW_ENCOUNTERS[index]) + ". ");
        } else outputText(index == 10 ? "WARDEN — OUTER SHELL. " : "WARDEN — INNER CORE. ");
        if (index < stage) {
            outputText("The chamber is quiet; its containment lights have changed from red to amber. The hazards here have settled, and the service passages remain open.\n\n");
        } else if (index > stage) {
            outputText("The next seal has not yet opened. You must secure the preceding containment chamber before entering.\n\n");
        } else if (index < 10) {
            outputText("Through the reinforced glass you can see " + String(HOLLOW_ENCOUNTERS[index]) + " moving in the dark. The lock recognizes your presence and begins to cycle.\n\n");
            if (index % 2 == 1) outputText("A pressure trap guards the entrance. The maintenance engravings mark a safe route; rushing across the plates could be fatal.\n\n");
        } else {
            outputText(index == 10
                ? "At the heart of the annex an armored sentinel rises from a cradle of black glass. A second shape moves behind its breastplate.\n\n"
                : "The broken Warden's outer shell lies on the floor. Its inner body has torn loose, drawing power from the surviving conduits.\n\n");
        }
        // Corridor order follows a serpentine route through three columns and four rows.
        // The next room only opens after the previous encounter is resolved.
        var north:int = -1, south:int = -1, west:int = -1, east:int = -1;
        switch (index) {
            case 0: east=1; break;
            case 1: west=0; east=2; break;
            case 2: west=1; south=3; break;
            case 3: north=2; west=4; break;
            case 4: east=3; west=5; break;
            case 5: east=4; south=6; break;
            case 6: north=5; east=7; break;
            case 7: west=6; east=8; break;
            case 8: west=7; south=9; break;
            case 9: north=8; west=10; break;
            case 10: east=9; west=11; break;
            case 11: east=10; break;
        }
        // Prevent entering an unopened chamber; historical rooms can always be revisited.
        if (north > stage) north=-1;
        if (south > stage) south=-1;
        if (west > stage) west=-1;
        if (east > stage) east=-1;
        SceneLib.dungeons.setDungeonButtons(
            north < 0 ? null : curry(hollowRoom, north),
            south < 0 ? null : curry(hollowRoom, south),
            west < 0 ? null : curry(hollowRoom, west),
            east < 0 ? null : curry(hollowRoom, east)
        );
        // The dungeon navigation builder clears the portrait, so select the
        // exact specimen AFTER the navigation buttons are configured.
        hollowSelectEncounterSprite(index);
        if (index == stage && stage < 12) {
            if (index < 10 && index % 2 == 1) {
                addButton(0,"Trace service marks",hollowSafePassage);
                addButton(1,"Rush through",hollowTrapDeath);
            } else addButton(0, index >= 10 ? "Challenge Warden" : "Enter chamber", hollowStartFight);
        }
        if (index == 11 && stage >= 12) {
            recoverConcordanceOnReturn();
            outputText("The Warden's core is cold. Your Hollow Star Concordance resonates against the empty containment seals.\n\n");
        }
        addButton(2,"Leave annex",hollowStarMenu);
    }
    private function hollowSafePassage():void {
        clearOutput();
        outputText("You follow the maintenance engravings, stepping around plates that have been polished by years of concealed movement. A bank of spikes snaps shut behind you instead of through you.\n\n");
        menu(); addButton(0,"Fight",hollowStartFight); addButton(1,"Retreat",hollowStarMenu);
    }
    private function hollowTrapDeath():void {
        clearOutput();
        outputText("You sprint over the nearest plate. The passage answers with a solid clang. Heavy shutters seal the exits and the floor unfolds into an array of hooked blades. The ancient machinery never pauses to ask whether you were a prisoner or a rescuer.\n\n");
        outputText("There is no safe ground left. The last blade closes in before you can reach the locked door.\n\n");
        doNext(EventParser.gameOver);
    }
    /** Match the scene portrait to the exact specimen index in the game. */
    private function hollowSelectEncounterSprite(index:int):void {
        var specimens:Array = [
            SpriteDb.s_hollowAntlerhound, SpriteDb.s_hollowHarpy,
            SpriteDb.s_hollowGorgon, SpriteDb.s_hollowMyconid,
            SpriteDb.s_hollowLeviathan, SpriteDb.s_hollowBoneweaver,
            SpriteDb.s_hollowChimera, SpriteDb.s_hollowVesperbat,
            SpriteDb.s_hollowColossus, SpriteDb.s_hollowMirrorbeast,
            SpriteDb.s_hollowWardenShell, SpriteDb.s_hollowWardenInner
        ];
        spriteSelect(Class(specimens[Math.max(0, Math.min(11, index))]));
    }

    private function hollowStartFight():void {
        var stage:int = int(flags[kFLAGS.ZENNI_HOLLOW_STAGE]);
        if(stage<0 || stage>11) {hollowAnnex();return;}
        hollowSelectEncounterSprite(stage);
        clearOutput();
        if(stage<10) {
            outputText("The containment grille rises. "+String(HOLLOW_ENCOUNTERS[stage])+" enters the light, every grafted feature moving with a mind of its own. The chamber locks behind you.\n\n");
            startCombat(new HollowStarComposite(stage));
        } else {
            outputText(stage==10 ? "The Warden's first shell sets itself against you, drawing its shields closed.\n\n" : "The Warden's inner body breaks free of its restraints with a star-bright scream.\n\n");
            startCombat(new HollowStarWarden(stage==10?1:2));
        }
    }
    public function hollowAfterVictory():void {
        CoC.instance.inCombat = false;
        player.clearStatuses(false);
        statScreenRefresh();
        var stage:int=int(flags[kFLAGS.ZENNI_HOLLOW_STAGE]);
        clearOutput();
        if(stage<10) {
            outputText("The "+String(HOLLOW_ENCOUNTERS[stage])+" falls still. The glass seals around the chamber shift from red to amber, and the next door unlocks. Its design is a terrible triumph of forced combinations, not a creature born by choice.\n\n");
            flags[kFLAGS.ZENNI_HOLLOW_STAGE] = stage+1;
        } else if(stage==10) {
            outputText("The Warden's shell shatters under your final blow. For one breath the sentinel is still. Then a second shape stirs within the wreckage, unfolding long limbs between the broken plates. The real guardian is waking.\n\n");
            flags[kFLAGS.ZENNI_HOLLOW_STAGE]=11;
        } else if(stage==11) {
            flags[kFLAGS.ZENNI_HOLLOW_STAGE]=12;
            if(flags[kFLAGS.ZENNI_HOLLOW_CONCORDANCE] ==0) {
                flags[kFLAGS.ZENNI_HOLLOW_CONCORDANCE]=1;
                player.gems += 1500;
            }
            recoverConcordanceOnReturn();
            outputText("The Warden's inner core splits, and every sealed door in the annex answers with a single clear chime. From the cradle you recover the Hollow Star Concordance: a six-pointed instrument that settles into a steady light at your touch. The defeated core's reserve of 1,500 gems is yours as well.\n\n");
            outputText("In the silence afterward, you understand something Zenni has spent years trying to put into words. An experiment does not become a person because the maker wills it. It becomes a person when it can say no.\n\n");
        }
        menu(); addButton(0,"Continue",hollowAnnex); addButton(1,"Leave",hollowStarMenu);
    }
    public function hollowAfterDefeat():void {
        CoC.instance.inCombat=false;
        player.clearStatuses(false);
        statScreenRefresh();
        clearOutput();
        outputText("Your strength fails inside the sealed annex. The containment shutters close behind you, cutting off the stairs. A machine catalogues your vital signs without recognizing that it is looking at a dying person. Its needles descend. There will be no rescue from the rooms below the Hollow Star.\n\n");
        doNext(EventParser.gameOver);
    }

    private function innerSanctuary():void {
        clearOutput();
        outputText("A round chamber opens beneath a roof of dark rock. The stairs were carved generations ago, but the rail is polished steel. Thin filaments run along the walls toward a heavy door. On a work slate someone has written: 'If this fails again, start with the insulation. — Z.'\n\n");
        if ((flags[PHYL_DESTROYED_PRE]>0 && flags[MET]==0) || flags[BETRAYED]>0) {
            outputText("The frame is empty. Broken crystal dust clings to the seams. A second set of brackets lies nearby, freshly removed. Whoever made this vault has already begun changing the safeguards.\n\n");
            menu(); addButton(0,"Leave",explorer.done); return;
        }
        if (flags[REVEAL]>0 || flags[MET]==0) {
            if (flags[PHYL_DESTROYED_PRE]>0) outputText("The broken frame has been dismantled. In its place hangs a smaller, newly polished crystal with a different arrangement of filaments. Whatever was destroyed here did not stay irreplaceable.\n\n");
            else outputText("Beyond the door, a multifaceted crystal hangs in a carefully made frame. The filaments connected to it look unpleasantly like living veins. An etched brass plate carries Zenni's six-pointed mark.\n\n");
            menu(); addButton(0,"Examine crystal",examinePhylactery); addButton(1,"Leave",explorer.done);
        } else {
            outputText("The inner door is sealed. A layered locking mechanism runs through the frame; it will take more than casual force to open.\n\n");
            menu(); addButton(0,"Leave",explorer.done);
        }
    }
    private function examinePhylactery():void {
        clearOutput();
        outputText("The crystal gives off an almost imperceptible pulse. Not a heartbeat, exactly. The object looks less like a treasure and more like something that is keeping watch. A small inscription reads: 'Return, reconstruct, remember.'\n\n");
        menu(); addButton(0,"Break it",confirmPhylactery); addButton(1,"Leave intact",innerSanctuary);
    }
    private function confirmPhylactery():void {
        clearOutput(); outputText("The crystal's facets catch the light as you raise your hand. Breaking a deliberate safeguard like this is not a small decision.\n\n");
        menu(); addButton(0,"Destroy",destroyPhylacteryScene); addButton(1,"Leave it",examinePhylactery);
    }
    private function destroyPhylacteryScene():void {
        destroyPhylactery();
        clearOutput();
        if (flags[BETRAYED] > 0) {
            spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
            outputText("The crystal breaks. Its last pulse runs along the copper threads and through the stone, and the door behind you opens with a violent crack. Zenni stands in the archway, all six eyes fixed on the empty frame. Her claws flex as she realizes what she is seeing.\n\n");
            outputText("\"You knew what that was.\" Her voice is steady, but there is nothing gentle in it. \"I told you what the Queen did when she wanted a creature she could own. I told you what Phoenix Tower did when they thought my life was an experiment. You heard those things and you came here anyway.\"\n\n");
            outputText("She steps across the broken glass. \"Did you think this would make me mortal? That I would fall apart because you found one crystal? There are other anchors. Backups. Safeguards you will never find. You haven't proved that I can be killed for good. You've only proved that you wanted to try.\" Her wings flare, and the heat of her anger fills the chamber.\n\n");
            outputText("\"I trusted you near my work, my family, and my life. You decided you knew better than I did what should happen to me.\" She bares her fangs. \"I am not afraid of you. I am furious. If you came here for a fight, then look me in the eye and take it. If you want to run, you'd better be faster.\"\n\n");
            menu();addButton(0,"Fight",startBetrayalCombat);addButton(1,"Run",attemptBetrayalEscape).hint("You can escape only if you are faster than Zenni.");
            return;
        }
        outputText("The crystal crumbles into pale dust. Nothing rises from it. Only the hiss of a spent mechanism remains. Far away, its maker is still alive, and the rest of her safeguards are beyond your reach.\n\n");
        menu(); addButton(0,"Leave",explorer.done);
    }
    private function betrayedEntrance():void {
        betrayalConfrontation();
    }
    /** Each new visit to her laboratory provokes another hostile encounter. */
    private function betrayalConfrontation():void {
        spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
        clearOutput();
        var visits:int = int(flags[LAB_CONFRONTATIONS]);
        flags[LAB_CONFRONTATIONS] = visits + 1;
        if (visits == 0) {
            outputText("The door opens, but Zenni has already cleared the worktable. She stands between you and the rest of the lab, six eyes fixed on you. None of her hands are holding tools.\n\n");
            outputText("\"You came back.\" She takes a step closer. \"You broke into the one place I thought was safe. You broke an anchor I trusted you to leave alone.\"\n\n");
            outputText("\"And for what? You thought you could make me mortal?\" Her claws flex. \"That crystal was one safeguard. I have others. Other anchors, backups you will never find. You didn't take away my second chances. You took away my reason to trust you.\"\n\n");
            outputText("Fire runs along her wings. \"The Queen wanted to own me. The Tower wanted to see how many times I could die. I told you all of that. And you still decided my life was yours to tamper with.\" She bares her fangs. \"So don't stand there waiting for me to be afraid. I'm angry.\"\n\n");
        } else if (visits % 3 == 1) {
            outputText("The laboratory's familiar lights come on one by one. Zenni waits beside the locked lower stair, looking at you without surprise.\n\n");
            outputText("\"Again?\" She shuts her notebook with one hand. \"Did you think I would forget if you gave me enough time? I remembered your face when you broke that crystal. I remember it perfectly.\" Her wings open. \"Leave while you still can. Or try me.\"\n\n");
        } else if (visits % 3 == 2) {
            outputText("A small metal latch clicks behind you. Zenni rises from her desk, looking exhausted until she sees who has entered. Her expression hardens.\n\n");
            outputText("\"I used to be happy when you walked through that door.\" She sounds almost surprised by the admission. Then her claws slide free. \"I won't make that mistake twice.\"\n\n");
        } else {
            outputText("Zenni lowers a half-finished instrument onto the table. She doesn't bother asking why you're here.\n\n");
            outputText("\"I made more safeguards. You know that, don't you?\" She gives a sharp, humorless smile. \"Go on, then. Show me what you came to do.\"\n\n");
        }
        menu();
        addButton(0,"Fight",startBetrayalCombat);
        addButton(1,"Run",attemptBetrayalEscape).hint("Escape only if you are faster than Zenni.");
    }
    /** Called by Camp.doSleep before the ordinary sleep event sequence. */
    public function startBetrayalSleepAmbush():Boolean {
        if (flags[BETRAYED] <= 0 || flags[SLEEP_AMBUSH_DONE] > 0) return false;
        flags[SLEEP_AMBUSH_DONE] = 1; // Even a successful escape or victory exhausts this one-time event.
        sleepAmbushCombat = true; // Temporary combat origin: a win returns to camp.
        spriteSelect(isPerfected() ? SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype);
        clearOutput();
        outputText("You finally settle into bed. The camp grows quiet, and after a while even the wind stops bothering the canvas.\n\n");
        outputText("Something presses down beside you. Before you can open your eyes, a claw tears through the bedding where your throat had been. You roll away just as a wave of roaring fire floods the place you were sleeping.\n\n");
        outputText("Zenni stands on the other side of the ruined bed, her four hands trembling. \"You got to sleep,\" she says quietly. \"After what you did, you actually got to sleep.\"\n\n");
        outputText("Her wings flare. \"I haven't.\" She lunges again, giving you no chance to talk.\n\n");
        // Start real combat immediately, without an intermediate Fight/Run menu.
        startCombat(new ZenniBoss());
        // Her opening strike has a limited mechanical impact; it cannot kill the
        // player before the combat controls become available.
        if (player.HP > player.minHP() + 1) {
            var ambushDamage:Number = Math.max(1, Math.round(player.maxHP() * .12));
            player.HP = Math.max(player.minHP() + 1, player.HP - ambushDamage);
            statScreenRefresh();
        }
        return true;
    }
    private function startBetrayalCombat():void {
        sleepAmbushCombat = false;
        clearOutput();
        outputText("Zenni lunges without another word. This time she has no intention of holding back.\n\n");
        startCombat(new ZenniBoss());
    }
    private function attemptBetrayalEscape():void {
        // Compare against her actual scaled combat speed, not a guessed threshold.
        var pursuer:ZenniBoss = new ZenniBoss();
        clearOutput();
        if (player.spe > pursuer.spe) {
            outputText("You bolt for the exit before she can close the distance. Zenni strikes at empty air, then stops at the threshold, eyes burning. \"Keep running. You won't get another warning.\" You escape for now.\n\n");
            menu(); addButton(0,"Continue",explorer.done);
        } else {
            outputText("You turn to run, but Zenni is faster. She sweeps ahead of you, wings blocking the passage. \"No. You don't get to do that and walk away.\" She attacks.\n\n");
            sleepAmbushCombat = false;
            startCombat(pursuer);
        }
    }
    public function destroyPhylactery():void {
        if (flags[BETRAYED]>0) return;
        if (flags[MET] > 0) { flags[BETRAYED] = 1; flags[FOLLOWER] = 0; removeFromTeam(); }
        else { flags[PHYL_DESTROYED_PRE] = 1; }
    }
}
}
