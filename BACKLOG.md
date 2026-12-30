# Backlog

Deferred work, with the reason it was deferred. Entries move out of here when the reason stops holding.

- **`shellcheck` and a `make lint` target** — not installed. Add both together; a lint target that silently no-ops when
  the linter is absent is worse than no target at all.

- **`bats-support` / `bats-assert`** — not packaged for Arch. Plain `[[ ]]` assertions are adequate at five tests;
  revisit if the suite grows.

- **release-please** — `webui-forge-maestro` uses it, but a Workshop mod ships via Steam rather than GitHub releases,
  and monorepo configuration is not worth writing before there is anything to release. `CHANGELOG.md` is maintained by
  hand until then.

- **Static def cross-reference checker** — `make check` validates XML syntax only. It cannot catch a `<thingDef>` that
  references a def which does not exist; only loading the game does. A checker would close that gap and is a project in
  its own right.

- **AI-use disclosure in the Workshop description** — `README.md` carries one, but Workshop subscribers never see the
  README. `About.xml`'s `<description>` needs a condensed version before publishing. It has to cover generated art now,
  not only generated prose, which is the half a subscriber can actually see.

- **Start-page bookmark and PR-dashboard repo icon** — from the new-project checklist. Deferred until there is something
  worth linking to.

- **Glittermatter should not be recoverable when deconstructed** — all stored energy is spent hardening it in place, so
  there should be nothing left to reclaim. Needs a Harmony patch on `RimWorld.GenLeaving`;
  `resourcesFractionWhenDeconstructed` lives on `BuildableDef` and `StuffProperties` has no per-stuff equivalent.
  Requires a .NET SDK, which is not installed.

- **Matter reactors should eat rubbish** — filth and dropped junk within a short radius collected and destroyed, the way
  the trashcan mods do it. The lore has the machines taking apart anything refined they can reach, and rock only because
  it is what is there. Flavour rather than throughput: output should stay on the reactor's own clock, so that tidying
  the floor is not a production strategy. No vanilla comp destroys filth, so it needs a custom `ThingComp` and therefore
  a .NET SDK, which is not installed — the same blocker as the deconstruct patch.

- **The remaining source art** — the source image for everything that has a texture is in `art/Glittermatter/`; the
  generated reference sheets for the weapon lines not yet drawn are still outside the repo. When one is a keeper it goes
  in plain git, not LFS: git's trouble with binaries is churn rather than size. Deferred because they are drafts, and
  the rule is to commit the keeper, not the attempts. `art/<mod>/` at the repo root is the home, which keeps them out of
  the mod folder, since that ships to the Workshop, and out of `Common/Textures/`, since the game loads whatever it
  finds there into memory as a texture.

- **The weapons and the fabricator are not gated or sold** — the sniper line (matter sniper rifle, Beamrider, Banshee),
  the shotgun line (matter shotgun, Thumper, Prayer), the knife line (matter knife, Plasedge), the assault rifle line
  (matter assault rifle, LP assault rifle, Terminal Warrant), the LMG line (matter LMG, Mini-Gatling, Mandated Deluge)
  and the matter fabricator that makes them. The weapons' numbers and costs are decided, and `lore/weapons.md` has them.
  What is borrowed: every weapon uses vanilla sounds and vanilla's bullet picture, none has weapon tags or trade tags so
  no raider or trader carries one, and all of them sit behind glittermatter adaptation, the only research there is. The
  fabricator's cost is decided; its power draw is the machining table's. Deferred because the research that should gate
  each design is not designed yet.

- **Redraw the sniper rifles** — their textures are the generated drawings put through the flattening in
  `bin/cut-textures.py`, which removes detail and adds an outline but leaves the thin, realistic proportions. They look
  acceptable in game and no better. The fix is manual: thicker barrels and bodies, fewer and larger parts. Deferred
  because the flattened versions are good enough to keep working with.

- **The vat should feed the fabricator, and fill itself** — the reactor stores glittermatter and speeds up a linked
  fabricator, but its output still lands beside it for hauling, the fabricator works without any vat, and the operator
  carries the feedstock across. A vat that fills itself and a fabricator that requires one both need C#, and therefore a
  .NET SDK. Deferred with that; with code available the whole workflow may be redesigned instead of patched.

- **Hide the matter stored in a vat** — the stored blocks draw on top of the reactor, as items do on a shelf. Drawing
  the reactor on a layer above them hides the blocks and looks far worse, so that was reverted. Vanilla's bookcase is no
  model: it is a class of its own, written for books, with no fill-level textures. At least one storage mod is known to
  hide stored things, so it can be done in code. Deferred because it does not bother anyone yet.

- **The Banshee's scream** — its round should be heard all the way in, long before it arrives. It uses the sniper
  rifle's sounds and vanilla's bullet picture. No vanilla gun's projectile carries a flight sound, but the mortar shell
  does (`MortarRound_Ambient`, and `MortarRound_PreImpact` before it lands), so those can be tried before making an
  audio file. Deferred until the weapon's numbers have been played with.

- **The matter LMG's and the Mini-Gatling's numbers are first settings** — both have defs on the starting points in
  `lore/weapons.md`: the matter LMG with the vanilla LMG's accuracy at Good quality, the Mini-Gatling with the vanilla
  LMG's accuracy unchanged and vanilla's minigun bullet. Neither has been weighed against its pattern's budget the way
  the Mandated Deluge was, and none of the line's comparisons charge for reaching 30.9 where vanilla's LMG reaches 25.9.
  Deferred until they have been tried in game.

- **Check the Thumper and the Prayer against a shield belt** — the design is that a shield stops a HESH round and does
  not stop a net. The defs express that with `isRanged` on the damage type, set for HESH and absent for the net, on the
  memory that shields decide by that flag; it was not read from the game's code. Deferred until both have been fired at
  a shielded pawn in game.

- **The knives are drawn level and vanilla's may not be** — the knife textures lie horizontally, point to the right, and
  the defs copy the vanilla knife's `equippedAngleOffset` of -65. If vanilla draws its mêlée weapons on the diagonal, as
  remembered, a matter knife lies differently on the ground and sits at the wrong angle in the hand. Deferred until one
  has been seen in game; the fix is a rotation in the cut or a different angle in the def.

- **Load everything added since the Prayer in game** — the last log read was just after the Prayer's numbers. The knife
  line, the assault rifle line, the LMG line and the HESH and net damage types have passed `make check` and `make test`
  and have not been loaded. Still to see in play as well: that a blunt round does the damage expected against armour,
  that the tangle interrupts its target, and that the Thumper staggers a centipede.

- **Numbers that were proposed and not confirmed** — the LP assault rifle's 28% armour penetration and the net's half
  damage against buildings were suggested during the design and went in without a ruling. Deferred until they have been
  tried in play.

- **Reactor balance** — output rate, power draw and build cost are all first-pass. They want play testing rather than
  arithmetic.
