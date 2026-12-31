# Weapons

What the Matter Fabricator makes. Every vanilla weapon occupies a niche; glittermatter fills that same niche three times
over, at rising cost and rising absurdity.

These are not better weapons. They are the same weapons, with craftsmanship replaced by technology.

## The three patterns

| Pattern       | Vibe      | What it is                                                                                                           |
| ------------- | --------- | -------------------------------------------------------------------------------------------------------------------- |
| **Standard**  | ordinary  | The normal weapon, matterformed in a specialised workbench, quickly and accurately. Cheap, printed, mass-producible. |
| **Precision** | upgraded  | The same niche, with the improvements glittermatter allows, aimed squarely at that niche.                            |
| **Master**    | excessive | The same niche again, with excessive technology invested in dominating it.                                           |

"Ordinary, upgraded, excessive" is the vibe, not the description. The pattern names are what the defs are called.

Mechanically the tiers replace quality rolls with fixed stats — see **Implementation notes** in `../README.md`, which
covers why they are separate ThingDefs with no `CompQuality`.

| Pattern       | Approx. vanilla quality equivalent   | Intent                                                                |
| ------------- | ------------------------------------ | --------------------------------------------------------------------- |
| **Standard**  | **Good**                             | Cheap, deterministic mass production                                  |
| **Precision** | **Between Excellent and Masterwork** | Clearly superior engineered weapon, but not yet Masterwork-equivalent |
| **Master**    | **About Masterwork**                 | Technology substitutes for exceptional craftsmanship                  |

Standard is Good, one step above Normal. In vanilla a Good ranged weapon is a Normal one with its accuracy multiplied by
1.1, and its damage and armour penetration untouched; those do not move until Masterwork. A slight accuracy boost is
what makes sense for this tier.

This is however more of a power budget, quality is very standard in what it affects; matter weapons distribute that
power to get at the niche more directly. And there are a few weapons that are underpowered, "unusable" at the standard
level; those get a boost to where I think they could be so that they are a choice and not just dominated by another
weapon.

The default is plain: however exotic the technology, what it buys is a better weapon at the line's job. Some weapons —
mostly Master patterns — pick up a small mechanical tweak that falls out of their technology, such as the Banshee's
minimum range or the Mandated Deluge's single shots. Those tweaks appeared while the weapons were being described rather
than being planned in, and a weapon without one is not missing anything.

Precision ≈ Excellent+. This came out of looking at the actual vanilla quality scaling. Excellent ranged weapons aren't
enormously better overall because their quality modifier primarily gives them 120% accuracy, while ranged damage and AP
remain at 100%. There is a big jump to Masterwork.

And importantly, not Legendary. Legendary remains something genuinely exceptional that the deterministic fabrication
system doesn't casually reproduce.

The naming of the tiers also has a theme, and the theme is how generic a name is allowed to be. Standard weapons are
fully generic: some variation on Matter `<gun>`. Precision weapons are somewhat generic — named for the technology or
the _one obvious_ feature, the way a catalogue names things. Master Pattern weapons are given fanciful names of legend,
by a dedicated marketing team that spent three months deciding.

The Thumper is the exception. Officially it is a HESH launcher; it is called the Thumper because nobody knows what HESH
is and it goes thump.

These are the names people use. What the game calls them is a separate, duller question — def names are namespaced with
the mod, so the Banshee is `Glittermatter_Banshee`, because a def name has to be unique across every mod the player has
loaded. The repo's `CLAUDE.md` holds the rule.

### Manufacturing costs

Generally replace the steel price of the vanilla counterpart with glittermatter. Component cost is unchanged; and of
course the work required is _very_ low. If the materials are next to the workbench, it is reasonable to make the weapon
you need while raiders are attacking the door.

A Precision pattern costs twice the glittermatter of the Standard one, and a Master pattern three times. The extra is
not more material in the weapon. Glittermatter is thousands of different machines, adapted to whatever matter is free
locally, and the higher patterns need the rarer ones. Using more glittermatter is a kind of sifting: the machines that
are no use to the pattern are discarded, and only their energy is extracted. Much of the mass that went in is lost as
dust.

That is the default. A Precision or Master pattern can also require more specialised material, where the weapon calls
for it.

## The lines

First the targeted vanilla niches, with the weapon that represents each one and gives the line its name.

| #  | Line           | Vanilla weapon    | Basic niche                  | What distinguishes it                                                                                  |
| -- | -------------- | ----------------- | ---------------------------- | ------------------------------------------------------------------------------------------------------ |
| 1  | Knife          | Knife             | Fast mêlée                   | Low commitment, quick attacks; basic close-combat weapon                                               |
| 2  | Sword          | Sword             | Heavy mêlée                  | More decisive mêlée attacks; trades speed/cost for greater effectiveness                               |
| 3  | Autopistol     | Autopistol        | Light handgun                | Quick, handy, short-range general-purpose sidearm                                                      |
| 4  | Revolver       | Revolver          | Heavy handgun                | Slower but harder-hitting pistol; more emphasis on individual shots                                    |
| 5  | Machine pistol | Machine pistol    | Light automatic              | Very short-range volume of fire; pistol-sized automatic weapon                                         |
| 6  | Heavy SMG      | Heavy SMG         | Heavy close-range automatic  | Powerful, accurate short/medium-range automatic fire; excellent general combat weapon inside its range |
| 7  | Shotgun        | Pump shotgun      | Close-range stopping power   | Deliberate, extremely powerful close-range attacks against individual targets                          |
| 8  | Chain shotgun  | Chain shotgun     | Close-range volume           | Trades reach for enormous short-range damage output; handles multiple/rapid targets better than pump   |
| 9  | Assault rifle  | Assault rifle     | General-purpose rifle        | Good range, accuracy and automatic fire; deliberately broad applicability                              |
| 10 | LMG            | LMG               | Sustained rifle-calibre fire | Volume of fire at useful rifle ranges; built to reward bracing and deployment                          |
| 11 | DMR            | Bolt-action rifle | General long-range rifle     | Accurate, powerful long-range shots without the extreme specialisation of a sniper rifle               |
| 12 | Sniper         | Sniper rifle      | Extreme precision/range      | Maximum ability to hit difficult targets at long distance, paid for with low rate of fire              |

Line names default to the vanilla reference and are expected to drift off it — line 7 is the shotgun line and contains
exactly one shotgun glittermatter weapon, and line 11 is named for the job rather than for the bolt it no longer has.

An alternate view of the same idea:

|                 | **Lighter / faster / broader** | **Heavier / more specialised** |
| --------------- | ------------------------------ | ------------------------------ |
| Mêlée           | Knife                          | Sword                          |
| Handgun         | Autopistol                     | Revolver                       |
| Short automatic | Machine pistol                 | Heavy SMG                      |
| Close stopping  | Pump shotgun                   | Chain shotgun                  |
| Rifle automatic | Assault rifle                  | LMG                            |
| Rifle precision | Bolt-action                    | Sniper rifle                   |

Handguns are not really viable in vanilla, the drawbacks of carrying around an assault rifle all the time aren't really
represented. To give _some_ reason for them to exist, they give a modest boost to movement speed, the inverse of heavier
weapons.

Ideally that would be a lack of a penalty instead; but I'm not reworking all of vanilla just to support one idea. I
considered giving a similar speed boost to mêlée, but no. It gives handguns a specialised niche: being able to run away
from mêlée combatants.

## Line 1 — Knife

**Niche: fast mêlée.** Low commitment and quick attacks. The line remains the weapon for getting repeated attacks in
rather than winning through one enormous hit.

| Pattern   | Weapon       | Character                                                                 |
| --------- | ------------ | ------------------------------------------------------------------------- |
| Standard  | Matter knife | Cheap, standardised matterformed knife; approximately the vanilla niche.  |
| Precision | Plasedge     | Glittermatter body with a small plasteel edge; fast, precise and vicious. |
| Master    |              |                                                                           |

### Matter knife

The basic matterformed knife. No Stuff variation and no quality roll: the fabrication program produces the same weapon
every time.

Technically the _only_ input to the fabrication is energy, since a knife is all steel, so it only costs glittermatter —
which could be an advantage in itself.

### Plasedge

A fixed composite design rather than a Stuff weapon. Glittermatter supplies the structure and a small amount of plasteel
is concentrated where it matters: the edge. Its performance budget leans into attack speed as well as damage/AP.

### Numbers

Both are a vanilla knife of Good quality, with the numbers a stuff and a quality would have produced written out. The
vanilla row is read from the 1.7.5041 defs; each attack is damage and cooldown in seconds.

| Weapon       | Equivalent to       | Handle, blunt | Blade, cut  | Point, stab | Hit points | Glittermatter      |
| ------------ | ------------------- | ------------- | ----------- | ----------- | ---------- | ------------------ |
| Knife        | Normal, steel       | 9 / 2.0       | 12 / 1.5    | 13 / 2.0    | 100        |                    |
| Matter knife | Good steel knife    | 9.9 / 2.0     | 13.2 / 1.5  | 14.3 / 2.0  | 100        | 30                 |
| Plasedge     | Good plasteel knife | 8.91 / 1.6    | 14.52 / 1.2 | 15.73 / 1.6 | 280        | 30, and 6 plasteel |

Good multiplies mêlée damage by 1.1. Steel changes nothing. Plasteel multiplies sharp damage by 1.1, blunt damage by
0.9, every cooldown by 0.8 and hit points by 2.8. The Plasedge is exactly the plasteel knife, and the matter knife
exactly the steel one. The Plasedge costs the matter knife's glittermatter and 6 plasteel, not the doubled glittermatter
of a Precision pattern. It is literally the same knife with only the edge in plasteel, so in concept slightly different
from the other weapons: nothing is being sifted for rarer machines.

There is no Master pattern: nobody knows yet what it would be.

## Line 2 — Sword

**Niche: heavy mêlée.** More decisive individual attacks than the knife line, with greater commitment between attacks.

| Pattern   | Weapon       | Character                                                                           |
| --------- | ------------ | ----------------------------------------------------------------------------------- |
| Standard  | Matter sword | Standardised matterformed sword; straightforward heavy mêlée.                       |
| Precision | Plasfoil     | Extremely light composite sword with a plasteel edge; speed without giving up bite. |
| Master    |              |                                                                                     |

### Matter sword

The basic fixed-pattern sword: cheap, fast to fabricate and deliberately unremarkable.

### Plasfoil

Glittermatter makes it possible to put material only where the structure needs it, producing a very light blade with a
small amount of plasteel concentrated at the edge. It distinguishes itself through unusually quick recovery for a sword
and high AP.

## Line 3 — Autopistol

**Niche: mobility and reaction.** A light handgun is something a pawn can carry without paying the mobility cost of a
full-sized weapon. It is not intended to beat rifles in a straight firefight.

However, since RimWorld doesn't have a general move penalty for being armed, this is a slight bonus instead. Gameplay
over realism.

| Pattern   | Weapon                | Character                                                                     |
| --------- | --------------------- | ----------------------------------------------------------------------------- |
| Standard  | Matter autopistol     | Cheap light handgun; quick handling and no movement penalty.                  |
| Precision | Electrothermal pistol | Electrically vaporises an inert propellant for consistent, controllable fire. |
| Master    | Familiar              | A talking pistol strapped to the arm; more companion than weapon.             |

### Matter autopistol

The basic sidearm idea stated plainly: light, quick and cheap. Its principal advantage is that carrying it does not slow
the pawn down. In a fair fight, pistol beats mêlée.

### Electrothermal pistol

Electrical energy vaporises an inert working fluid or propellant to launch the projectile. The technology is used for
consistency and handling rather than turning a pistol into a rifle: quick warmup, quick follow-up shots and good
short-range performance.

### Familiar

A pistol strapped to the forearm that talks. Fiction is full of talking guns — Cyberpunk 2077's smart pistol among them
— and the Familiar is one of them: more pet than weapon. It is a babysitter in a dangerous world.

The idea is the same as a persona weapon's, but the core is far simpler. It talks and has a personality, and it helps
with simple things — a reminder, a word on how to take the next shot. Nobody will mistake it for a real AI.

It knows who it belongs to. Every Familiar is biocoded to the first pawn who equips it, and will not work for anyone
else.

The benefit of the company is small and deliberately so: the pawn carrying it is a little calmer. Mechanically that is a
lowered mental break threshold, about −0.02, which delays breaks exactly as much as +2 mood would without appearing in
the mood list. A real mood thought would be better, but nothing in vanilla grants one for carrying a particular weapon,
and that would need C#. A slight global work speed bonus was the fallback, and is the wrong flavour: a babysitter keeps
you calm, it does not make you work faster.

Two things here are still to be confirmed in game. Vanilla only ever sets `biocodeOnEquip` on the persona weapons' comp,
so whether the ordinary `CompProperties_Biocodable` accepts it is unchecked. And vanilla uses `equippedStatOffsets` only
for movement speed; it should apply to `MentalBreakThreshold` just the same, but nobody has watched it do so.

## Line 4 — Revolver

**Niche: heavy handgun.** Preserve handgun mobility while putting disproportionate power into individual shots.

| Pattern   | Weapon            | Character                                                                       |
| --------- | ----------------- | ------------------------------------------------------------------------------- |
| Standard  | Matter revolver   | Simple heavy sidearm; slower but harder hitting than the autopistol line.       |
| Precision | EM-boosted pistol | Deliberately excessive hand cannon; electromagnetic assistance boosts the shot. |
| Master    | Auto-3            | Three-round burst so fast the recoil arrives after the last round has left.     |

### Matter revolver

A conventional matterformed heavy pistol. It gives up rate of fire for stronger individual shots while retaining the
mobility advantage of the handgun class.

### EM-boosted pistol

A somewhat ridiculous Desert-Eagle-like solution: conventional propulsion gets electromagnetic assistance. High damage
and penetration for a handgun, paid for in cadence and handling rather than by pretending it is a general-purpose rifle.

### Auto-3

Inspired by RoboCop's Auto 9, which is already a legendary weapon; the marketing team only had to change the number. The
3 is the burst.

It fires three rounds so quickly that the shooter does not have time to feel the recoil. All three have left the barrel
before the kick reaches the hand, so all three go where the first was aimed. That keeps it in the line rather than
taking it out: the niche is power in individual shots, and three rounds on one point are one very heavy shot delivered
in three parts.

How that is done in game is open. It may be a three-round burst with almost no gap between the rounds, or a single heavy
shot whose bullet sprite shows three rounds travelling together. The second is truer to "one shot in three parts"; which
one works is for testing to decide.

## Line 5 — Machine pistol

**Niche: very short-range volume of fire.** The light automatic: compact, fast and intended to put many small
projectiles into a nearby target.

| Pattern   | Weapon                | Character                                                        |
| --------- | --------------------- | ---------------------------------------------------------------- |
| Standard  | Matter machine pistol | Cheap compact automatic weapon.                                  |
| Precision | Fléchette pistol      | Fully automatic pistol firing large numbers of small flechettes. |
| Master    |                       |                                                                  |

### Matter machine pistol

The vanilla idea reproduced cheaply: a compact automatic weapon whose advantage is volume rather than reach or
individual shot power.

### Fléchette pistol

A high-rate automatic firing small fléchettes. It leans harder into the machine-pistol niche: lots of ammunition and
lots of projectiles at very short range, without trying to become a Heavy SMG.

### Master pattern — not yet named

The same semi-stable crystal as the Master SMG in line 6, driven the same way, and behaving the same way: on impact the
sliver hardens enough to penetrate, then shatters. These slivers are simply too small for the shattering to become an
explosion.

So it is the Master SMG on a smaller scale rather than its opposite. Mechanically that is good armour penetration for
the line, with the damage the Master SMG adds by exploding left out.

## Line 6 — Heavy SMG

**Niche: heavy close-range automatic.** A genuinely good primary weapon inside its range: more substantial than the
machine-pistol line, but still giving up rifle reach.

| Pattern   | Weapon     | Character                                                                        |
| --------- | ---------- | -------------------------------------------------------------------------------- |
| Standard  | Matter SMG | Straightforward matterformed heavy SMG.                                          |
| Precision | Sabot SMG  | Heavy pistol rounds carrying saboted penetrators; trades some raw damage for AP. |
| Master    |            |                                                                                  |

### Matter SMG

Vanilla's "heavy" distinguishes it from nothing — the light SMG is the machine pistol — so the matter version drops the
qualifier.

The vanilla niche without embellishment: strong automatic fire at short to medium range, fabricated cheaply and
consistently.

### Sabot SMG

Fires heavy pistol-calibre cartridges containing smaller saboted penetrators. Compared with the vanilla Heavy SMG, its
identity leans away from raw damage and toward armour penetration while remaining unmistakably an SMG.

### Master pattern — not yet named

Still explosive penetrators, only needlessly complex. The weapon fires slivers of semi-stable crystal, driven
electromagnetically. On impact the crystal hardens enough to penetrate, and then it shatters; a sliver this size is
large enough that the shattering is an explosion.

Where the Sabot SMG traded damage for penetration, this gets both: the sliver goes through the armour, and the damage
happens on the far side of it. The explosion is inside the target, not around it, so mechanically it is a high-damage,
high-penetration bullet rather than one with a blast radius — area bursts are the chain shotgun line's business.

The Master machine pistol in line 5 fires the same crystal, in slivers too small for the shattering to explode.

Names considered so far: Glass Cannon and Glass SMG come closest, without either one settling it. Hailstone would follow
the Storm gun's weather, but does not fit the weapon very well.

## Line 7 — Shotgun

**Niche: short-range stopping power.** Somewhat unfilled in vanilla, this leans into the anti-mech side of weaponry.

| Pattern   | Weapon         | Character                                                                 |
| --------- | -------------- | ------------------------------------------------------------------------- |
| Standard  | Matter shotgun | Conventional matterformed shotgun.                                        |
| Precision | Thumper        | Large-bore HESH weapon; short-range, enormous blunt alpha strike.         |
| Master    | Prayer         | Bespoke close-range solution to things you desperately do not want close. |

### Matter shotgun

Pistol grip, roughly a SPAS-12. The niche stated plainly and made cheaply. A little stronger than a pump shotgun, as
that is one of the weak vanilla weapons, and given the rest of the line the strength is armour penetration: it fires a
slug at 35%, the charge rifle's figure, where the pump shotgun's blast is 14%.

### Thumper

Officially a HESH launcher. Closer to an M79, built around short-range HESH. Not a shotgun any more — the line is named
for where it started, not for what it holds.

The weapon itself is simple and fairly easy to use: a breech-loader. The rounds are the funny bits. Each carries its own
compressed gas charge, which throws a slow projectile with a HESH warhead. The round does the work, not the weapon.

### Prayer

A grenade launcher fed from something like a hopper on top, firing explosive nets. The net tangles the one target it
hits, then explodes. Massively complex to get right: an explosive net tangled in the hopper is the obvious failure and
the whole engineering problem. But when a scyther is at near-mêlée range, all you have is a Prayer.

### Numbers

The vanilla row is read from the 1.7.5041 defs. Accuracy is touch, short, medium and long. All four share a warmup of
0.9 seconds and a cooldown of 1.25.

| Weapon         | Damage | Against armour | Stopping power | Projectile speed | Range | Accuracy                 |
| -------------- | ------ | -------------- | -------------- | ---------------- | ----- | ------------------------ |
| Pump shotgun   | 18     | Sharp, 14%     | 3              | 55               | 15.9  | .80 / .87 / .77 / .64    |
| Matter shotgun | 18     | Sharp, 35%     | 3              | 55               | 15.9  | .88 / .96 / .85 / .70    |
| Thumper        | 25     | Blunt          | 3.2            | 40               | 15.9  | .80 / .87 / .77 / .64    |
| Prayer         | 30     | Blunt          | 3.2            | 40               | 12.9  | 1.00 / 1.00 / 1.00 / .86 |

The Thumper keeps the matter shotgun's cycle, hits harder and is slightly less accurate: the pump shotgun's own
accuracy, without the Good-quality factor. Its damage is blunt, which no vanilla gun deals. Mechanoids carry far less
blunt armour than sharp — a centipede 22% against 72% — and that is the line's anti-mech lean made plain. A heavier,
slower single shot of 40 was considered and set aside: it would have made the weapon do the work, where the Thumper's
point is that the round does.

Its stopping power is 3.2, against 3 for the pump shotgun and the matter shotgun. A hit staggers anything whose body
size is no greater than the stopping power, and a centipede's is 3.0: the Thumper staggers a centipede for certain, and
nothing worse. The next size up is the tunneler's 3.5.

The point of the Prayer is damage. That is why the net is explosive: the net is only the delivery mechanism for the
damage, as HESH is for the Thumper, so its damage is blunt too. It hits the one target it tangles. The tangle itself is
a quarter of a second of stun and no more; a net that held its target for seconds was considered and is not what the
weapon is. Short as it is, well below the cycle time, the interruption is valuable: the target still has to complete
whatever it was doing, and a net landing makes it start again. That an interrupted target restarts its aim has not been
confirmed in game.

Its accuracy is the pump shotgun's at Masterwork, which reaches the cap inside 25 cells, so within its range the weapon
does not miss. At 30 damage on the line's cycle that is 14 damage a second, above what vanilla's chain shotgun manages
once its accuracy is counted and below its raw 18.8. The price is the range, 12.9, the chain shotgun's, and three times
the glittermatter.

The two rounds deal two damage types of the mod's own, both vanilla's blunt damage in every other respect. HESH is blunt
at range: a shield stops it as it stops a bullet, and it keeps blunt damage's bonus against buildings, half as much
again, which is what HESH was made for. A net is blunt and not a ranged hit, so a shield does not stop it, and it does
half damage to a building: a net does not usually deploy as expected against a wall. Every other matter weapon deals the
same damage type as its vanilla counterpart.

## Line 8 — Chain shotgun

**Niche: close-range volume.** Where the shotgun line solves one nearby problem decisively, this line solves the problem
that there are several of them.

| Pattern   | Weapon               | Character                                                               |
| --------- | -------------------- | ----------------------------------------------------------------------- |
| Standard  | Matter chain shotgun | Cheap matterformed version of the vanilla close-range bullet hose.      |
| Precision | Storm gun            | Stacked-projectile weapon with absurd instantaneous close-range output. |
| Master    |                      |                                                                         |

### Matter chain shotgun

A conventional matterformed chain shotgun, with the usual short range and enormous close-range output.

### Storm gun

Inspired by stacked-projectile / Metal-Storm-like concepts: multiple projectiles are loaded in the barrel and fired
electronically at an absurd instantaneous rate. It delivers a terrifying burst and pays for it with substantial
downtime. Unlike the Thumper, this is explicitly the weapon for volume.

### Master pattern — not yet named

The idea so far is programmable airburst. Every round carries a small explosive charge and a fuse the weapon sets as it
fires, so each one bursts at the distance of whatever it was aimed at — including just behind the cover the target is
using. A spray of them deals with a group rather than one target, which is this line's job; misses still burst beside
the target and wear the cover down.

Vanilla projectiles already support a small explosion radius, so this is XML. The radius has to stay very small: every
round is a blast, and that includes the ones landing next to the colonists who are in the way.

## Line 9 — Assault rifle

**Niche: general-purpose rifle.** The deliberately broad weapon: useful range, accuracy and automatic fire without
dominating a specialised weapon inside its speciality.

| Pattern   | Weapon               | Character                                                          |
| --------- | -------------------- | ------------------------------------------------------------------ |
| Standard  | Matter assault rifle | Straightforward general-purpose matterformed rifle.                |
| Precision | LP assault rifle     | Liquid-propellant rifle; controlled, tunable general-purpose fire. |
| Master    | Terminal Warrant     | Fires when it is pointed at something worth hitting.               |

### Matter assault rifle

The boring answer is intentional: a cheap, deterministic assault rifle that is good at most ordinary firefights and
exceptional at none of them. It is the vanilla assault rifle at Good quality and nothing else: accuracy .66 / .77 / .72
/ .61 where vanilla's is .60 / .70 / .65 / .55, with the same bullet, burst, cycle and range.

### LP assault rifle

Short for liquid-propellant assault rifle, which is the whole of the name and meant to be.

Uses liquid propellant, allowing the weapon to meter the charge rather than accepting a fixed cartridge load. The
technology serves the assault-rifle niche rather than creating a gimmick: reliable, controllable general-purpose
performance.

It fires the same kind of bullet as any assault rifle. The damage and the armour penetration come from adapting the shot
to the target on the fly: 13 damage where the assault rifle's bullet does 11, and 28% armour penetration, between a
rifle bullet's and the charge rifle's 35%. The variable propellant also makes the rifle harder to get used to, so its
accuracy is the matter assault rifle's, Good, and no better. Against a Masterwork assault rifle it hits about as hard
and less often, and is ahead only against armour.

### Terminal Warrant

The assault rifle carrying the same fire-control system as the Mandated Deluge (see line 10): the shooter holds the
trigger and points, and the weapon decides when a shot is worth taking. Where the Deluge spends that system on volume,
the Warrant spends it on precision — fewer shots, each of them placed. The assault rifle is the precision tool of the
pair; the LMG is suppression.

The shooter still aims. What the rifle takes over is the decision to pull the trigger when the shot is good, so it gives
the shooter no bonus: a poor shot is still a poor shot. A rifle that fires only when the shot is good is simply a more
accurate rifle.

Its budget is a Masterwork assault rifle's, part of it spent on that. Each shot does 14 damage, the Masterwork bullet's
13.75. It fires single shots on 0.3 seconds of warmup and 0.8 of cooldown, so three shots take 3.3 seconds where the
assault rifle's burst of three takes 3.0, about 7% less raw output. In return its accuracy is .90 / 1.00 / .98 / .83,
the assault rifle's at Legendary, where Masterwork is .81 / .95 / .88 / .74. Counting accuracy it is level with a
Masterwork assault rifle at 12 cells and a little ahead at 25; the first shot also leaves 0.7 seconds sooner, and none
is spent on a target that has already dropped. A bonus to the shooter's accuracy and a slower 1.3-second cycle were
considered and set aside.

## Line 10 — LMG

**Niche: sustained rifle-calibre fire.** The answer to "there are a lot of them": longer-ranged and more sustained than
the close-range volume weapons.

| Pattern   | Weapon          | Character                                                                 |
| --------- | --------------- | ------------------------------------------------------------------------- |
| Standard  | Matter LMG      | A dedicated light machine gun, which vanilla's is not.                    |
| Precision | Mini-Gatling    | Compact rotary rifle-calibre weapon built for sustained high-volume fire. |
| Master    | Mandated Deluge | Automatic shooting rather than automatic fire.                            |

### Matter LMG

A conventional matterformed LMG — and, unlike vanilla's, a dedicated one.

Vanilla's LMG does not read as a light machine gun. It hits harder than the assault rifle with a slower round and
reaches less far, which is the profile of a full-calibre gun, not of a squad automatic weapon firing the rifle's
cartridge. It is also cheaper than the assault rifle, because it takes fewer components. So the line does not take its cost from vanilla's LMG. It takes the assault rifle's, plus a tenth, because a machine gun is a bigger, heavier, more complex weapon: 66 glittermatter and 8 components where the assault rifle line costs 60 and 7.

The Matter LMG is the dedicated version: the assault rifle's round and the assault rifle's reach, fired in the LMG's
six-round burst. It is literally the same round, just fired from a different platform. The damage comes down to the
assault rifle's, the range goes up to the assault rifle's, and the accuracy lands wherever it has to for the whole to
spend the same budget as vanilla's LMG. Range costs budget — but with accuracy at long range as poor as the LMG's, not
enough to eat the whole damage reduction, so the accuracy probably ends up a little above vanilla rather than below it.

The LMG's real problem is not this mod's to solve. Vanilla's is weak because the game omits the reasons a machine gun is
inconvenient, leaving its shooting as the only thing left to balance against; the fix is a separate mod, sketched in
`ideas/support-weapons.md` at the repo root, which moves that cost into bracing and deployment. It needs C#, so this
line is defined without it and would simply be better alongside it.

### Mini-Gatling

A compact multi-barrel weapon firing rifle ammunition. It is deliberately distinct from the Storm gun: the Storm
produces an absurd instantaneous close-range burst; the Mini-Gatling provides sustained volume at useful rifle ranges.

It leans into the burst. The damage per round drops again, below the Matter LMG's, and the burst gets longer and faster.
That breaks from the line's one round on purpose: a lighter bullet, to allow the higher volume.

There is no spin-up penalty. Real rotary guns do not wind up before they fire; that is game fiction, and this weapon
does not borrow it. Warmup is the time spent bringing the weapon to bear, here as everywhere else.

### Mandated Deluge

The Deluge replaces automatic fire with automatic shooting.

The shooter holds the trigger in and points the weapon at the enemy. A low-level expert system watches what the barrel
is pointed at and closes the firing circuit when that is something worth hitting. The shooter still has to point it at
the right thing; what is taken out of their decision loop is the timing of the shot. It is the old principle — how does
an officer dig a hole? He says: "Sergeant, I need a hole here."

Mechanically there is no burst. The weapon fires single shots with a very short warmup and a very short cooldown, which
gives a rate of fire slower than a burst while it lasts but comparable over a fight. The burst's weakness goes with it:
a burst weapon whose target goes down mid-burst stops there and still pays the cooldown, where the Deluge simply picks
its next shot. That is the point of the weapon, not a side effect, and the numbers have to pay for it.

The same system makes the shooter's own trigger habits matter less. _Trigger-happy_ and _careful shooter_ are both about
how quickly the trigger is pulled, and as far as can be told without disassembling it, the game applies them to warmup
and not to cooldown. With most of the cycle moved into cooldown, the weapon has taken that decision away: trigger-happy
loses most of its edge, and careful shooter — usually counted among the weakest traits — loses most of its penalty and
becomes a good one. How much of each depends on how the cycle is split between warmup and cooldown, which is a dial for
balancing rather than a fixed property.

The Deluge is back to the line's exact round, with the advanced control system behind it. Its budget is a Masterwork LMG
plus a little, because vanilla's LMG is underpowered and probably not an LMG at all. The round at Masterwork is 13.75
damage: the Deluge rounds it down to 13 for the platform's inherent inaccuracy, where the Terminal Warrant rounds it up
to 14. Its accuracy stays at LMG levels, the Masterwork LMG's .54 / .65 / .47 / .35, and the fire rate makes up the
budget: single shots on 0.25 seconds of warmup and 0.28 of cooldown, about 1.9 a second. On its chosen target it lands 7
to 8% more than a Masterwork LMG at every distance. Against a Masterwork assault rifle it is about a fifth ahead at 12
cells and a little behind at 25, with nearly one stray shot a second where the rifle wastes one in eight seconds.

Considered and set aside: the earlier starting point of 10 damage at two shots a second, which landed less than a
Masterwork LMG; 14 damage at 1.7 shots a second; accuracy a step past Masterwork with a slower rate; and the plain LMG's
accuracy at 2.3 shots a second, a stronger weapon than the budget allows.

The Terminal Warrant in line 9 carries the same system, and the two names share a theme for that reason. A warrant and a
mandate are both authority handed down: the shooter delegates the decision to fire, and the weapon acts on it. The theme
is authority, not law.

### Numbers

Nothing below is settled except the vanilla rows, which are read from the 1.6.4871 defs, and the Terminal Warrant's and
the Mandated Deluge's, which their own sections explain. The Matter LMG's accuracy is the vanilla LMG's at Good quality
and the Mini-Gatling's is the vanilla LMG's unchanged; both are first settings. Every other figure is a starting point
to play with, and the comparison script will move them. They are recorded so the intent behind each weapon has numbers
attached, not because the numbers are right.

**Accuracy bands are fixed distances, not fractions of the weapon's range.** _Touch_ is 3 tiles, _short_ 12, _medium_ 25
and _long_ 40 — `Verse.ShootTuning` in the 1.6.4871 assembly. A weapon's accuracy is the hit chance contributed by the
weapon at that distance, before the shooter, cover, weather and the target's size are applied; the wiki has it
interpolated between the bands, which has not been checked against the assembly. A weapon whose range stops short of 40
never uses its _long_ figure at full value, so vanilla's LMG, at 25.9 tiles, barely gets past _medium_.

Cycle time is warmup, plus the gaps between the shots of the burst, plus cooldown; there are 60 ticks to a second. _Raw
DPS_ is damage times shots per second, before accuracy and armour. None of the bullets involved sets an armour
penetration, so the game derives it from damage; the exact rule is for the script to settle.

| Weapon           | Damage | Burst        | Warmup (s) | Cooldown (s) | Range | Accuracy (touch / short / medium / long) | Shots/s | Raw DPS |
| ---------------- | ------ | ------------ | ---------- | ------------ | ----- | ---------------------------------------- | ------- | ------- |
| Assault rifle    | 11     | 3 @ 10 ticks | 1.0        | 1.7          | 30.9  | .60 / .70 / .65 / .55                    | 0.99    | 10.9    |
| LMG              | 12     | 6 @ 7 ticks  | 1.8        | 1.6          | 25.9  | .40 / .48 / .35 / .26                    | 1.51    | 18.1    |
| Minigun          | 10     | 25 @ 5 ticks | 2.5        | 1.5          | 30.9  | .20 / .25 / .25 / .18                    | 4.17    | 41.7    |
| Matter LMG       | 11     | 6 @ 7 ticks  | 1.8        | 1.6          | 30.9  | .44 / .53 / .39 / .29                    | 1.51    | 16.6    |
| Mini-Gatling     | 10     | 10 @ 5 ticks | 1.8        | 1.6          | 30.9  | .40 / .48 / .35 / .26                    | 2.41    | 24.1    |
| Mandated Deluge  | 13     | single shot  | 0.25       | 0.28         | 30.9  | .54 / .65 / .47 / .35                    | 1.88    | 24.4    |
| Terminal Warrant | 14     | single shot  | 0.3        | 0.8          | 30.9  | .90 / 1.00 / .98 / .83                   | 0.91    | 12.7    |

The top three rows are vanilla. Multiplying raw DPS by medium accuracy, vanilla's assault rifle beats vanilla's LMG at
25 tiles — 7.1 against 6.3.

That is the bleak reading, and it undersells the LMG. A miss is not a bullet that vanished: it carries on and hits
something, even if that is only a wall, the cover or the ground. Against a group, some of those strays hit other
enemies, and the ones that hit cover wear it down. Hit chance against the chosen target is the measure that matters for
the precision weapons and the one that matters least for the volume ones — which the comparison script will have to
account for rather than inherit.

## Line 11 — DMR

**Niche: general long-range rifle.** Accurate and powerful at range, but not the extreme specialist represented by the
sniper line.

| Pattern   | Weapon      | Character                                                                                   |
| --------- | ----------- | ------------------------------------------------------------------------------------------- |
| Standard  | Matter DMR  | Straightforward matterformed long-range rifle.                                              |
| Precision | Smart rifle | Packed with electronics and control systems for accurate, reasonably quick long-range fire. |
| Master    | Argus       | A rifle carried on a robotic shoulder arm and aimed from a separate controller.             |

### Matter DMR

A cheap fixed-pattern version of the vanilla long-range general-purpose rifle.

### Smart rifle

Packed with sensors, electronics and assorted widgets to improve precision and firing cadence at long range. It does not
have the sniper rifle's extensive targeting specialisation and does not try to match an assault rifle's rapid fire.

The barrel is stabilised electronically, and everything that does the stabilising has to fit somewhere, so the rifle is
very bulky. What sits where the scope would be is not a scope: it is a small screen showing what the rifle's camera
sees.

### Argus

Barely recognisable as a rifle. The shooter wears a harness, the harness carries a robotic arm on the shoulder, and the
arm holds the entire rifle. The weapon is still braced against the shoulder, and the magazine is still changed by hand.

There is no trigger and no grip. Aiming is done through a separate controller, so the shooter's hands are never on the
rifle except to reload it.

## Line 12 — Sniper

**Niche: extreme precision and range.** The weapon for the particular difficult target over there that needs shooting.

| Pattern   | Weapon              | Character                                                         |
| --------- | ------------------- | ----------------------------------------------------------------- |
| Standard  | Matter sniper rifle | Conventional matterformed sniper rifle.                           |
| Precision | Beamrider rifle     | Laser-guided in-flight correction for extreme precision.          |
| Master    | Banshee             | Guided gyrojet rounds; screams all the way in, helpless up close. |

### Matter sniper rifle

The standard sniper niche produced cheaply and deterministically: long range, high precision and a low rate of fire.

### Beamrider rifle

The rifle fires a laser at its own projectile. Selective heating or ablation steers the projectile in flight while the
weapon's electronics track both projectile and target. The shooter still aims at the target; the correction system makes
that difficult long-range shot substantially less difficult.

The shooter fires first and aims afterwards. Most of the time a sniper rifle spends lining up the shot, the Beamrider
spends after the trigger is pulled, holding the laser on the round while it flies. The whole cycle is as long as any
sniper rifle's; the shot simply leaves at the start of it.

The correction is to the shooter's aim, so it is the shooter the rifle improves. A sniper rifle is already about as
accurate as a rifle can be at the ranges it is used at, and the Beamrider's advantage is that a mediocre shot lands too.
Cover and weather count against it as against any rifle, and for the Beamrider that is as it should be.

### Banshee

An evolution of gyrojet technology. Every round is a small rocket carrying its own guidance package: the rifle points,
and the round flies itself the rest of the way. A guidance package per shot is the sort of expense only a matter
fabricator makes casual.

It screams on the way in. A motor burning all the way to the target is not quiet, and the sound arrives long before the
round does. Anyone who has heard it once knows what it means, and what it means has already been decided. The marketing
team did not have to work for this one.

The catch is the same one gyrojets have always had: the round is still accelerating when it leaves the barrel. Up close
the Banshee is feeble, and it is the line's trade taken to its limit — where the Prayer is for the thing already on top
of you, the Banshee is no help to you whatsoever. Mechanically that is a minimum range, which vanilla verbs already
support.

In the description somewhere:

> It started out as Probability Evaluating Neural Intelligence Subcritical Electro Navigating Vehicle; but that was
> aborted as engineering limitations prohibited use of a technology beginning with "Y".

### Numbers

The vanilla row is read from the 1.7.5041 defs. Accuracy is touch, short, medium and long, and no weapon's accuracy goes
above 1.

| Weapon              | Damage | Warmup (s) | Cooldown (s) | Range | Accuracy                | Shooter accuracy |
| ------------------- | ------ | ---------- | ------------ | ----- | ----------------------- | ---------------- |
| Sniper rifle        | 25     | 3.5        | 1.5          | 44.9  | .50 / .70 / .88 / .90   |                  |
| Matter sniper rifle | 25     | 3.5        | 1.5          | 44.9  | .55 / .77 / .97 / .99   |                  |
| Beamrider rifle     | 25     | 1.5        | 3.5          | 44.9  | .60 / .84 / 1.00 / 1.00 | +4               |
| Banshee             | 31     | 3.5        | 1.5          | 44.9  | .68 / .95 / 1.00 / 1.00 | +6               |

The matter sniper rifle is the vanilla rifle at Good quality. The Beamrider's accuracy is the vanilla rifle's at
Excellent, which is all the cap leaves room for, so the rest of its tier is the bonus to the shooter: four points of
shooting accuracy, where Royalty's gunlink gives three.

The Banshee is the vanilla rifle at Masterwork: accuracy times 1.35, and damage and armour penetration times 1.25. Its
round guides itself, so its bonus to the shooter is six. It cannot fire at anything within 12.9 cells, just past the
short accuracy band.

It keeps the ordinary cycle, aim and then fire, where the Beamrider fires first. With the time in warmup, the shooter's
trigger habits count in full — _trigger-happy_ and _careful shooter_, which as far as can be told act on warmup — and
that suits a missile that guides itself: all the shooter contributes is when to let it go.

Its range is the sniper rifle's and no more, deliberately. The longest turrets — the uranium slug turret, the
mini-slugger, and the auto charge and auto inferno turrets of a mech cluster — reach 45.9, one cell further than any
sniper rifle, so they can always shoot back. Letting the Banshee outrange them would make it more powerful than
intended: it already hits easily and has the damage, and does not need the range too.

## Out of scope

The patterns multiply by tech level as well — industrial and spacer — but vanilla puts only the charge rifle on the
spacer tier, so there is no full set of references to fill. That axis is a submod, not part of this tree.
