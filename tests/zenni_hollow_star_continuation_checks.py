#!/usr/bin/env python3
"""Focused content and fight-initialization regressions for Zenni/Hollow Star.

This is a source-level test, not a substitute for a Flash Player run.
"""
from pathlib import Path
import re
import sys

root = Path(__file__).resolve().parents[1] / 'classes/classes'
composite = (root/'Scenes/NPCs/HollowStarComposite.as').read_text()
boss = (root/'Scenes/NPCs/ZenniBoss.as').read_text()
combat = (root/'Scenes/Combat/Combat.as').read_text()
zenni = (root/'Scenes/NPCs/ZenniScene.as').read_text()
checks = []

def check(description, success):
    checks.append((description, bool(success)))
    print(('PASS' if success else 'FAIL') + '  ' + description)

def method_prefix(src, declaration):
    start = src.index(declaration)
    body = src.index('{', start)
    return src[body:src.index('monster.prepareForCombat();',body)]

# All long descriptions must begin with exactly one article, and not a doubled
# article caused by concatenating Monster.a with a pre-articled description.
entries = re.findall(r'\["[^"]+",\s*"(a|an)",\s*"([^"]+)"', composite)
check('Ten unique composite data entries', len(entries) == 10)
for index, (article, description) in enumerate(entries):
    check('Composite %02d starts with one grammatical article' % (index+1),
          description.lower().startswith(article+' ') and not re.match(r'^(?:a|an)\s+(?:a|an)\s+', description, re.I))
check('Composite long description uses pre-articled description only',
      'long = "Before you is " + String(spec[2])' in composite and
      '"Before you is " + String(spec[1])' not in composite)

# Battle prose must not reveal the biological donor/lineage. Dialogue elsewhere
# teaches these discoveries, so combat strings intentionally avoid names.
quoted = re.findall(r'"(?:\\.|[^"\\])*"', boss)
for lineage in ('Ember', 'True Dragon', 'sphinx', 'siren', 'manticore', 'Harpy Queen', 'Phoenix Tower'):
    check('Boss dialogue hides research origin: '+lineage,
          all(re.search(r'\b'+re.escape(lineage)+r'\b', txt, re.I) is None for txt in quoted))
check('Ember-derived special still has gameplay scaling',
      'flags[kFLAGS.ZENNI_DRAGON_SPECIAL] > 0' in boss and
      'player.takeFireDamage(Math.round(d * 1.5), true);' in boss)

# Saved flags need to be cleared even when an encounter ends unexpectedly or
# starts through the immediate path, before any actor can take their turn.
for name in ('startCombatImpl(', 'startCombatImmediateImpl('):
    body = method_prefix(combat,'public function '+name)
    for field in ('ZENNI_TURN_ACTED','ZENNI_PARTY_GUARD','ZENNI_PARTY_REBIRTH_USED','ZENNI_PARTY_PANDORA_USED'):
        check(name+' clears '+field, f'flags[kFLAGS.{field}] = 0;' in body)
    for field in ('zenniEnemyTargetsFollower','zenniEnemyAction'):
        check(name+' clears '+field,field+' = false;' in body)

# The user-approved existing Zenni art is not part of this patch: no SpriteDb
# or res/sprites mutation is necessary for these content fixes.
check('Dungeon remains 12-room map', 'DUNGEON_HOLLOW_STAR_01 + index' in zenni)
check('Both original Zenni forms still selected by scene',
      'SpriteDb.s_zenniPerfected : SpriteDb.s_zenniPrototype' in zenni)

# Prevent regressions in legacy slot migration and guard narration.
travel = zenni.split('public function isTraveling():Boolean {', 1)[1].split('private function clearLegacySlots()', 1)[0]
check('Legacy slot migration precedes follower eligibility check',
      'flags[FOLLOWER] = 1;' in travel and
      travel.index('flags[FOLLOWER] = 1;') < travel.index('return flags[FOLLOWER] > 0'))
check('Betrayal prevents legacy companion restoration',
      travel.index('flags[BETRAYED] > 0') < travel.index('flags[FOLLOWER] = 1;') and
      'clearLegacySlots();' in travel.split('return false;', 1)[0])
check('Guard combat narration hides phoenix lineage',
      not re.search(r'Zenni shields you with her phoenix wings', zenni, re.I))

passed = sum(ok for _, ok in checks)
print(f'\nSUMMARY {passed}/{len(checks)} focused checks passed')
if passed != len(checks): sys.exit(1)
