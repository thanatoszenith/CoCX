#!/usr/bin/env python3
"""Static regression checks for the Zenni/Hollow Star content overlay.

Runs without a Flash runtime. Does not replace gameplay testing.
"""
from pathlib import Path
from hashlib import sha256
import re
import struct
import sys

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / 'classes/classes'
ZENNI = (SRC / 'Scenes/NPCs/ZenniScene.as').read_text()
UI = (SRC / 'Scenes/Combat/CombatUI.as').read_text()
ACTIONS = (SRC / 'Scenes/Combat/CombatFollowersActions.as').read_text()
DUNGEON = (SRC / 'Scenes/Dungeons/DungeonEngine.as').read_text()
MAPS = (SRC / 'Scenes/Dungeons/DungeonMaps.as').read_text()
DB = (SRC / 'display/SpriteDb.as').read_text()
FLAGS = (SRC / 'GlobalFlags/kFLAGS.as').read_text()
COMBAT = (SRC / 'Scenes/Combat/Combat.as').read_text()
RESULTS=[]

def check(label, cond):
    RESULTS.append((label,bool(cond)))
    print(('PASS' if cond else 'FAIL')+'  '+label)

def body_of(source, signature):
    p=source.index(signature)
    start=source.index('{',p)
    depth=0
    for i in range(start,len(source)):
        if source[i]=='{': depth+=1
        elif source[i]=='}':
            depth-=1
            if depth==0: return source[start:i+1]
    raise ValueError('Unterminated AS3 function: '+signature)

# Prior regression: DungeonEngine.setDungeonButtons calls spriteSelect(null), so
# changing the order breaks all new encounter portraits in the actual map UI.
room=body_of(ZENNI,'public function hollowRoom(index:int)')
check('Dungeon menu clears selected sprite', 'spriteSelect(null)' in body_of(DUNGEON,'public function setDungeonButtons('))
check('Encounter portrait selected after dungeon navigation',
      room.index('SceneLib.dungeons.setDungeonButtons(') < room.index('hollowSelectEncounterSprite(index);'))
check('All twelve rooms registered for dungeon resume',
      all(f'DUNGEON_HOLLOW_STAR_{i:02d}' in DUNGEON for i in range(1,13)))
check('Twelve room portrait choices exist',
      len(re.findall(r'SpriteDb\.s_hollow[A-Z]\w+',body_of(ZENNI,'private function hollowSelectEncounterSprite(')))==12)
check('All ten encounter descriptions exist',
      len(re.findall(r'"(?:Ashen Antlerhound|Gloamglass Harpy|Mire-Eyed Gorgon|Ironjaw Myconid|Tidebone Leviathan|Crowned Boneweaver|Thunderbrood Chimera|Lantern Vesperbat|Frostbramble Colossus|Star-Scarred Mirrorbeast)"',ZENNI)) >= 10)
check('Dungeon boss stages are 10 and 11', 'stage==10?1:2' in body_of(ZENNI,'private function hollowStartFight()'))
check('Completed reward grants gems once', 'if(flags[kFLAGS.ZENNI_HOLLOW_CONCORDANCE] ==0)' in body_of(ZENNI,'public function hollowAfterVictory()'))
check('Concordance completion-recovery method is gated',
      'if (int(flags[kFLAGS.ZENNI_HOLLOW_STAGE]) < 12) return;' in body_of(ZENNI,'private function recoverConcordanceOnReturn()'))
check('Concordance repair checked on return', 'recoverConcordanceOnReturn();' in body_of(ZENNI,'private function hollowStarMenu()'))
check('Concordance repair checked on final victory', 'recoverConcordanceOnReturn();' in body_of(ZENNI,'public function hollowAfterVictory()'))
for n in range(4):
    check(f'Legacy companion slot {n} migrated',
          f'flags[kFLAGS.PLAYER_COMPANION_{n}] == "Zenni"' in body_of(ZENNI,'public function isTraveling()')
          and f'flags[kFLAGS.PLAYER_COMPANION_{n}] == "Zenni"' in body_of(ZENNI,'private function clearLegacySlots()'))
check('Zenni manual orders available', 'showZenniManualTurn();' in UI and 'zenniCombatAction(choice)' in UI)
check('Zenni manual Guard/Treat separate', '"Guard"' in UI and '"Treat PC"' in UI and 'if (choice == 8)' in ACTIONS and 'if (choice == 9)' in ACTIONS)
check('Zenni combat mode persisted in saved flags', 'ZENNI_COMBAT_MODE' in FLAGS and 'flags[kFLAGS.ZENNI_COMBAT_MODE]' in ZENNI)
check('Manual Pandora limited to once per battle', 'ZENNI_PARTY_PANDORA_USED] == 0' in UI and 'ZENNI_PARTY_PANDORA_USED] = 1' in ACTIONS)
check('Zenni guard damage interception in enemy turn', 'ZENNI_PARTY_GUARD' in COMBAT and 'zenniEnemyTargetsFollower' in COMBAT)
check('Betrayal choices present', '"Fight"' in ZENNI and '"Run"' in ZENNI and 'attemptBetrayalEscape' in ZENNI)
check('No forbidden mane narrative in ZenniScene', not re.search(r'\bmane\b',ZENNI,re.I))
check('No forbidden manticore tail text', not re.search(r'\bmanticore tail\b',ZENNI,re.I))
check('A regular scorpion tail described', 'scorpion tail' in ZENNI.lower())
# IDs in the mod-owned flag range must remain collision-free.
ids = re.findall(r'public\s+static\s+const\s+(ZENNI_[A-Z0-9_]+)\s*:\s*int\s*=\s*(\d+)',FLAGS)
vals=[int(v) for _,v in ids]
check('Mod flag IDs unique', len(vals)==len(set(vals)))
# Validate PNG IHDR directly, never trust filenames.
png_paths = sorted((ROOT/'res/sprites').glob('hollow-*.png')) + sorted((ROOT/'res/sprites').glob('warden-*.png')) + sorted((ROOT/'res/sprites').glob('zenni-*.png'))
check('All 18 expected PNG assets exist', len(png_paths)==18)
for p in png_paths:
    data=p.read_bytes()
    valid=(data[:8]==b'\x89PNG\r\n\x1a\n' and len(data)>32 and struct.unpack('>II',data[16:24])==(224,224))
    check(f'PNG is 224x224: {p.name}',valid)
    check(f'PNG embedded: {p.name}',f'source="../../../res/sprites/{p.name}"' in DB)
# Preserve established artwork, rather than replacing it with placeholders.
ZENNI_SHA={
    'zenni-prototype.png':'dbd8cabf335062b0365b68e084b66514282ffba67264d1bb8fbb7e98446e7e67',
    'zenni-perfected.png':'9a9213776ea50fb499726f68853348182c33700e5c60dd10d921558c09a01b53'
}
for n,digest in ZENNI_SHA.items():
    check(f'Original approved Zenni art unchanged: {n}',sha256((ROOT/'res/sprites'/n).read_bytes()).hexdigest()==digest)
# Route structure uses 12 IDs and should be bidirectional and connected.
switch=room.split('switch (index) {',1)[1].split('\n        }',1)[0]
ROUTE={}
for index,body in re.findall(r'case\s+(\d+):([^\n]*?break;)',switch):
    ROUTE[int(index)]={k:int(v) for k,v in re.findall(r'\b(north|south|west|east)=(\d+);?',body)}
check('Twelve rooms have directional entries',set(ROUTE)==set(range(12)))
opposite={'north':'south','south':'north','east':'west','west':'east'}
check('Every corridor is bidirectional',all(ROUTE.get(dst,{}).get(opposite[d])==src for src,dirs in ROUTE.items() for d,dst in dirs.items()))
visited=set([0]);front=[0]
while front:
    node=front.pop()
    for other in ROUTE.get(node,{}).values():
        if other not in visited: visited.add(other);front.append(other)
check('All twelve rooms reachable through corridor graph', len(visited)==12)
check('Unopened corridor routing is stage locked',all(f'if ({d} > stage) {d}=-1;' in room for d in ('north','south','west','east')))

passed=sum(ok for _,ok in RESULTS)
print(f'\nSUMMARY {passed}/{len(RESULTS)} static checks passed')
if passed<len(RESULTS): sys.exit(1)
