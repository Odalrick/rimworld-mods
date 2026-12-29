# The Matter Reactor

A seed of glittermatter, powered and directed. It is the only source of glittermatter there is.

## How it feeds

A reactor is a box about a metre on a side, and what is inside it is a seed of glittermatter — machines far too small
and far too numerous to be worth counting. There are more of them in there than there are cells in the body of whoever
installed it, by a margin wide enough to make the comparison pointless. The number that means anything is the number of
distinct designs in the seed, and that is a matter of thousands; see Adaptation below.

Given power and direction, they grow a network of leaching tunnels down through the rock below, dissolve whatever useful
elements they find, and carry them back to be built into more of themselves. "Ambient matter" is the polite phrase; in
practice it is eating the ground.

What comes out is stacked as blocks of gripping micromachines, the format the material is stored in everywhere else.

## What it eats besides rock

Rock is slow. Anything that has already been refined is far easier to take apart, so a running reactor keeps machines
out on the floor around it, collecting whatever has been dropped and left — scrap, shards, spoilage, the ordinary litter
of a working colony — and carrying it back to be dismantled. The ground near a reactor stays conspicuously clean, and
colonists work out quickly that this is the cheapest way to make something go away.

It does not discriminate, and it is a box a metre on a side. What that implies about the disposal of things larger than
litter is obvious to everyone and discussed by nobody.

## The vat

The reactor is a vat, and it keeps what it makes. Finished glittermatter is stored in it, five stacks deep, and nothing
else is. It does not fill the room either: there is space to squeeze past one.

To a matter fabricator the vat is the hopper that provides its feedstock. A fabricator with vats linked to it works
faster, up to three of them.

## Slow on purpose

It is neither fast nor efficient. It simply never stops, and it never asks anyone to do the work. A colony scales its
supply by building more reactors and feeding them more power, which is why a glittermatter operation looks like a power
farm with a few small boxes attached.

## Adaptation

Glittermatter is not one machine but thousands of designs, each suited to elements that happen to be abundant somewhere.
The design library is the valuable part, and a techprint is how it travels.

Adapting that library to the rock under a particular set of feet is the research. The control transmitters are simple
once you hold the programs — what the techprint buys is the adapted design library, not the ability to build a radio.

## Why the first one cannot be built

A reactor is made of glittermatter, and reactors are the only source of it. The first one is therefore bought or looted,
never manufactured. Holding one does not, by itself, let you make another: the machines reproduce themselves, but they
do not carry the library that would let them be re-adapted.

Exotic traders carry them. That is the entire supply chain.

## Where the game disagrees

Points where the mod's mechanics do not match the fiction, recorded rather than quietly tolerated:

- **It eats nothing.** The leaching tunnels are flavour on the power draw; the reactor consumes watts and no matter at
  all, and does not care what is under it.
- **It does not fill itself.** What the reactor makes appears beside it, and a colonist carries it into the vat. The
  vanilla spawner does not put its output into its own building's storage.
- **A fabricator does not need a vat.** The vat is meant to be the hopper a fabricator cannot run without. Vanilla can
  require a linked building for research and for nothing else, so the link is a speed bonus, and the operator carries
  the feedstock across by hand. Both of these need C#; see `BACKLOG.md`.
- **It does not clear rubbish.** Filth and dropped junk within reach should be collected and destroyed, the way the
  trashcan mods do it — as flavour, not throughput, so output stays on the reactor's own clock. No vanilla comp destroys
  filth, so this needs C#; see `BACKLOG.md`.
