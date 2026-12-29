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

- **The remaining source art** — the source images for the reactor, the resource and the three sniper rifles are in
  `art/Glittermatter/`; the generated reference sheets for the other weapons are still outside the repo. When one is a
  keeper it goes in plain git, not LFS: git's trouble with binaries is churn rather than size. Deferred because they are
  drafts, and the rule is to commit the keeper, not the attempts. `art/<mod>/` at the repo root is the home, which keeps
  them out of the mod folder, since that ships to the Workshop, and out of `Common/Textures/`, since the game loads
  whatever it finds there into memory as a texture.

- **The weapons and the fabricator are stand-ins** — the sniper line (matter sniper rifle, Beamrider, Banshee), the
  shotgun line (matter shotgun, Thumper, Prayer) and the matter fabricator that makes them have defs so their textures
  can be judged in game and the weapons made in play, and nothing more. The sniper line, the matter shotgun and the
  Thumper are decided; `lore/weapons.md` has their numbers. The Prayer copies the matter shotgun's numbers and fires
  vanilla's shotgun blast with its sounds, although it is a launcher firing explosive nets. The costs are decided: the
  vanilla weapon's steel as glittermatter for Standard, twice and three times that for Precision and Master, components
  unchanged. Each takes ten seconds to make. The fabricator's cost is decided; its power draw is the machining table's,
  and it sits behind glittermatter adaptation, the only research there is. Deferred because the pattern tiers' stats and
  the research that should gate each design are not designed yet.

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

- **Reactor balance** — output rate, power draw and build cost are all first-pass. They want play testing rather than
  arithmetic.
