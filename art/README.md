# Source art

The images the mods' textures are cut from, one directory per mod. They are generated with image models and edited by
hand; the root `README.md` says so under "AI use". The game never sees this directory: it is outside every mod folder,
so nothing here ships to the Workshop or is loaded as a texture.

What is committed is the keeper, cleaned, and not the attempts. The untouched originals are kept outside the repo.

## The recipe

`bin/cut-textures.py` does every step, and its docstring and constants are the reference for what each one does and with
which numbers. It needs Python with Pillow.

A new image goes through `clean` on its way in. That crops it to the drawing and blanks the colour stored under fully
transparent pixels: an export from a larger sheet can carry the rest of the sheet there, invisible, at seven times the
file size.

```sh
bin/cut-textures.py clean ~/Pictures/export.png art/Glittermatter/thing.png
```

An image holding several drawings goes through `split` instead, which finds the drawings at the transparent gaps between
them and writes each out cleaned. The destinations are named in reading order: row by row, left to right within a row.

```sh
bin/cut-textures.py split ~/Pictures/sheet.png art/Glittermatter/first.png art/Glittermatter/second.png
```

A texture is then cut from the cleaned source with `plain` or `flattened`. Sources named in one call share a canvas
size, so things drawn at one scale keep their relative sizes. Name them in separate calls and each fills its own canvas.

`plain` only places and scales. It suits a drawing that already looks like the game's art, which the reactor and the
resource do.

`flattened` is for a drawing with too much fine detail, which is what the image models produce for weapons: realistic
proportions, a hairline outline, and a speck of contrast for every scope ring and rail slot. Beside vanilla's chunky,
flat-shaded weapons that reads as noise. Flattening removes the small detail, cuts each image to a handful of colours
and adds a heavy dark outline around the silhouette. It is a stopgap. It cannot thicken a barrel or reduce the number of
parts, so the real fix for such an image is to redraw it by hand, and a flattened texture is one that is still waiting
for that.

How large a thing draws in game is set by `drawSize` in its def, not by the cut, so it can be tuned without touching the
texture.

## How the current textures were made

The matter reactor:

```sh
bin/cut-textures.py plain 256 \
    art/Glittermatter/matter-reactor.png \
    mods/Glittermatter/Common/Textures/Glittermatter/Things/Building/MatterReactor.png
```

The matter fabricator:

```sh
bin/cut-textures.py plain 256 \
    art/Glittermatter/matter-fabricator.png \
    mods/Glittermatter/Common/Textures/Glittermatter/Things/Building/MatterFabricator.png
```

The three sniper rifles, together so that they keep their relative lengths:

```sh
weapons=mods/Glittermatter/Common/Textures/Glittermatter/Things/Item/Equipment/WeaponRanged
bin/cut-textures.py flattened 128 \
    art/Glittermatter/matter-sniper-rifle.png "$weapons/MatterSniperRifle.png" \
    art/Glittermatter/beamrider.png "$weapons/Beamrider.png" \
    art/Glittermatter/banshee.png "$weapons/Banshee.png"
```

The shotgun line, likewise together. These are drawn chunky enough to need no flattening:

```sh
bin/cut-textures.py plain 128 \
    art/Glittermatter/matter-shotgun.png "$weapons/MatterShotgun.png" \
    art/Glittermatter/thumper.png "$weapons/Thumper.png" \
    art/Glittermatter/prayer.png "$weapons/Prayer.png"
```

The assault rifle line and the LMG line came as one sheet of six, an assault rifle and an LMG on each row, and were
split from it:

```sh
bin/cut-textures.py split ~/Pictures/sheet.png \
    art/Glittermatter/matter-assault-rifle.png art/Glittermatter/matter-lmg.png \
    art/Glittermatter/lp-assault-rifle.png art/Glittermatter/mini-gatling.png \
    art/Glittermatter/terminal-warrant.png art/Glittermatter/mandated-deluge.png
```

All six are cut together, so an LMG stays larger than an assault rifle as drawn. They need no flattening either:

```sh
bin/cut-textures.py plain 128 \
    art/Glittermatter/matter-assault-rifle.png "$weapons/MatterAssaultRifle.png" \
    art/Glittermatter/lp-assault-rifle.png "$weapons/LPAssaultRifle.png" \
    art/Glittermatter/terminal-warrant.png "$weapons/TerminalWarrant.png" \
    art/Glittermatter/matter-lmg.png "$weapons/MatterLMG.png" \
    art/Glittermatter/mini-gatling.png "$weapons/MiniGatling.png" \
    art/Glittermatter/mandated-deluge.png "$weapons/MandatedDeluge.png"
```

The knife line came as a sheet of two, the matter knife above the Plasedge, and is cut the same way:

```sh
bin/cut-textures.py split ~/Pictures/sheet.png art/Glittermatter/matter-knife.png art/Glittermatter/plasedge.png
melee=mods/Glittermatter/Common/Textures/Glittermatter/Things/Item/Equipment/WeaponMelee
bin/cut-textures.py plain 128 \
    art/Glittermatter/matter-knife.png "$melee/MatterKnife.png" \
    art/Glittermatter/plasedge.png "$melee/Plasedge.png"
```

The glittermatter resource is the exception. `glittermatter-blocks.png` holds all three stack sizes in one image, kept
whole, and its textures predate `split`: the three were cut apart by hand at the transparent gaps between them, placed
on one shared canvas size and scaled to 128 pixels as `plain` would.
