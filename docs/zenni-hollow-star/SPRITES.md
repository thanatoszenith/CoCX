# Sprite inventory

The overlay contains 18 PNG files, all at 224×224 pixels: two Zenni forms, four daughter portraits, and twelve Hollow Star portraits.

## Color budgets

The Hollow Star and Zenni sprites use the requested visible-color budgets. Transparency is binary and is not counted as a visible color.

| Sprite group | Budget | Verified visible colors |
| --- | ---: | ---: |
| Zenni — perfected | 256 | 256 |
| Zenni — prototype | 32 | 32 |
| Hollow Star Warden — phase 2 | 64 | 62 |
| Hollow Star Thundercoil Mass | 32 | 32 |
| Warden phase 1 and the other nine composites | 8 | 8 each |

Warden phase 2 uses 62 colors, within its 64-color limit. The other requested budgets are met exactly.

## Daughter portraits

zenni-seraphine.png, zenni-vespera.png, zenni-ember.png, and zenni-frostwhisper.png come from the existing CoCX project. They were copied without editing. Their SHA-256 hashes match the imported review copies.

## Sheet

`SPRITESHEET.png` is a contact sheet assembled from the 18 original PNGs. The source portraits are placed at native size and remain unchanged.
