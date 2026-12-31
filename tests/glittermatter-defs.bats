#!/usr/bin/env bats
#
# Guards the def properties whose breakage is invisible during play.
# Balance numbers are deliberately NOT asserted here — they are meant to change.

setup() {
    REPO_ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
    DEFS="$REPO_ROOT/mods/Glittermatter/Common/Defs"
    ITEMS="$DEFS/ThingDefs_Items/Glittermatter.xml"
    BUILDINGS="$DEFS/ThingDefs_Buildings/MatterReactor.xml"
    WEAPONS="$DEFS/ThingDefs_Weapons"
    BASES="Glittermatter_BaseGun Glittermatter_BaseMeleeWeapon"
}

# Evaluate an XPath expression against a def file.
xp() {
    xmllint --xpath "$1" "$2" 2>/dev/null
}

@test "glittermatter cannot be traded" {
    run xp 'string(/Defs/ThingDef[defName="Glittermatter_Raw"]/tradeability)' "$ITEMS"
    [ "$output" = "None" ]
}

@test "glittermatter is excluded from generated items" {
    run xp 'string(/Defs/ThingDef[defName="Glittermatter_Raw"]/stuffProps/allowedInStuffGeneration)' "$ITEMS"
    [ "$output" = "false" ]
}

@test "glittermatter serves all three rigid stuff categories" {
    local cat
    for cat in Woody Stony Metallic; do
        run xp "count(/Defs/ThingDef[defName=\"Glittermatter_Raw\"]/stuffProps/categories/li[text()=\"$cat\"])" "$ITEMS"
        [ "$output" = "1" ]
    done
}

@test "the first reactor cannot be built" {
    # The cost list contains glittermatter, and reactors are its only source.
    # This one line is the entire bootstrap rule; without it the mod becomes
    # self-starting and nothing in play would look wrong.
    run xp 'count(/Defs/ThingDef[defName="Glittermatter_Reactor"]/costList/Glittermatter_Raw)' "$BUILDINGS"
    [ "$output" = "1" ]
}

@test "every texPath is namespaced to the mod" {
    # ContentFinder resolves a texPath across every active mod, not within the
    # owning one, and says so when it fails: "in any active mod or in base
    # resources". Two mods shipping Things/Building/MatterReactor.png means load
    # order picks the winner, and nothing warns — so the mod name goes first.
    local count
    count=$(grep -rho '<texPath>' "$DEFS" | wc -l)
    [ "$count" -ge 2 ]

    # A vanilla picture reused on purpose is named here. Anything else without
    # the prefix is taken for one of the mod's own textures missing it.
    local path vanilla=" Things/Projectile/Bullet_Big Things/Projectile/Bullet_Small "
    while read -r path; do
        [[ "$path" == Glittermatter/* || "$vanilla" == *" $path "* ]]
    done < <(grep -rho '<texPath>[^<]*</texPath>' "$DEFS" | sed -e 's|</\?texPath>||g')
}

@test "every defName and parent Name is namespaced to the mod" {
    # A defName must be unique within its def type across every loaded mod, and
    # a Name used for XML inheritance is looked up across all of them as well.
    local count
    count=$(grep -rhoE '<defName>|[[:space:]]Name="' "$DEFS" | wc -l)
    [ "$count" -ge 7 ]

    local name
    while read -r name; do
        [[ "$name" == Glittermatter_* ]]
    done < <(grep -rhoE '<defName>[^<]*|[[:space:]]Name="[^"]*' "$DEFS" | sed -E 's/^<defName>|^[[:space:]]Name="//')
}

@test "no matter weapon rolls a quality" {
    # The pattern tiers are fixed stats in place of quality rolls. A weapon that
    # picks up CompQuality still works; it just stops being deterministic.
    local file
    for file in "$WEAPONS"/*.xml; do
        run xp 'count(//compClass[text()="CompQuality"])' "$file"
        [ "$output" = "0" ]
    done

    # The vanilla bases that weapons are normally built on add CompQuality, so
    # the weapons hang off the mod's own bases, and those hang off BaseWeapon.
    local base
    for base in $BASES; do
        run xp "string(/Defs/ThingDef[@Name=\"$base\"]/@ParentName)" "$WEAPONS/BaseMatterWeapons.xml"
        [ "$output" = "BaseWeapon" ]
    done

    # A line is Standard, Precision and Master, or the first two where no
    # Master pattern has been thought of.
    local line_files=0
    for file in "$WEAPONS"/*Line.xml; do
        run xp 'count(/Defs/ThingDef[defName])' "$file"
        [[ "$output" == 2 || "$output" == 3 ]]
        run xp 'count(/Defs/ThingDef[defName][@ParentName!="Glittermatter_BaseGun" and @ParentName!="Glittermatter_BaseMeleeWeapon"])' "$file"
        [ "$output" = "0" ]
        line_files=$((line_files + 1))
    done
    [ "$line_files" -ge 3 ]
}

@test "matter weapons are made at a bench this mod defines" {
    # A recipe user that names a def which does not exist is not an XML error;
    # the weapons would simply be unmakeable, or the game would complain at load.
    local base bench
    for base in $BASES; do
        run xp "count(/Defs/ThingDef[@Name=\"$base\"]/recipeMaker/recipeUsers/li)" "$WEAPONS/BaseMatterWeapons.xml"
        [ "$output" = "1" ]

        bench=$(xp "string(/Defs/ThingDef[@Name=\"$base\"]/recipeMaker/recipeUsers/li)" "$WEAPONS/BaseMatterWeapons.xml")
        [[ "$bench" == Glittermatter_* ]]

        run xp "string(/Defs/ThingDef[defName=\"$bench\"]/thingClass)" "$DEFS/ThingDefs_Buildings/MatterFabricator.xml"
        [ "$output" = "Building_WorkTable" ]
    done
}

@test "matter weapons cost glittermatter and no steel" {
    # The manufacturing rule: the vanilla counterpart's steel becomes
    # glittermatter. A weapon without a cost list would be made from nothing.
    local file checked=0
    for file in "$WEAPONS"/*Line.xml; do
        run xp 'count(/Defs/ThingDef[defName][not(costList/Glittermatter_Raw)])' "$file"
        [ "$output" = "0" ]
        run xp 'count(/Defs/ThingDef[defName]/costList/Steel)' "$file"
        [ "$output" = "0" ]
        checked=$((checked + 1))
    done
    [ "$checked" -ge 3 ]
}

@test "every work table has a work giver handing out its bills" {
    # A bench nobody is assigned to still builds, takes bills and shows them.
    # Colonists just never come: WorkGiver_DoBill only looks at the benches
    # some WorkGiverDef lists under fixedBillGiverDefs.
    local bench checked=0
    while read -r bench; do
        local givers=0 file
        for file in "$DEFS"/WorkGiverDefs/*.xml; do
            run xp "count(/Defs/WorkGiverDef[giverClass=\"WorkGiver_DoBill\"]/fixedBillGiverDefs/li[text()=\"$bench\"])" "$file"
            givers=$((givers + output))
        done
        [ "$givers" = "1" ]
        checked=$((checked + 1))
    done < <(grep -rl '<thingClass>Building_WorkTable</thingClass>' "$DEFS" | xargs -r grep -ho '<defName>[^<]*' | sed 's/<defName>//')
    [ "$checked" -ge 1 ]
}

@test "the reactor stores raw glittermatter and nothing else" {
    # The fixed filter is the one the player cannot widen. A category in it,
    # or a second def, would turn every reactor into a general shelf.
    local filter='/Defs/ThingDef[defName="Glittermatter_Reactor"]/building/fixedStorageSettings/filter'
    run xp 'string(/Defs/ThingDef[defName="Glittermatter_Reactor"]/thingClass)' "$BUILDINGS"
    [ "$output" = "Building_Storage" ]
    run xp "string($filter/thingDefs/li)" "$BUILDINGS"
    [ "$output" = "Glittermatter_Raw" ]
    run xp "count($filter/*)" "$BUILDINGS"
    [ "$output" = "1" ]
    run xp "count($filter/thingDefs/li)" "$BUILDINGS"
    [ "$output" = "1" ]
}

@test "the fabricator links to a facility this mod defines" {
    local facility
    facility=$(xp 'string(/Defs/ThingDef[defName="Glittermatter_Fabricator"]/comps/li[@Class="CompProperties_AffectedByFacilities"]/linkableFacilities/li)' "$DEFS/ThingDefs_Buildings/MatterFabricator.xml")
    [[ "$facility" == Glittermatter_* ]]

    run xp "count(/Defs/ThingDef[defName=\"$facility\"]/comps/li[@Class=\"CompProperties_Facility\"])" "$BUILDINGS"
    [ "$output" = "1" ]
}

@test "Precision costs twice the Standard pattern's glittermatter or a specialised material, and Master three times" {
    # The ratio is the rule; the amounts are balance and free to change. The
    # patterns are in order in each line file: Standard, Precision, Master.
    local file checked=0 standard precision master
    for file in "$WEAPONS"/*Line.xml; do
        standard=$(xp 'string(/Defs/ThingDef[defName][1]/costList/Glittermatter_Raw)' "$file")
        precision=$(xp 'string(/Defs/ThingDef[defName][2]/costList/Glittermatter_Raw)' "$file")
        master=$(xp 'string(/Defs/ThingDef[defName][3]/costList/Glittermatter_Raw)' "$file")
        [ "$standard" -gt 0 ]
        # The default is twice the glittermatter. The other option is the
        # same glittermatter and a specialised material the Standard lacks.
        if [ "$precision" -ne $((standard * 2)) ]; then
            [ "$precision" -eq "$standard" ]
            run xp 'count(/Defs/ThingDef[defName][2]/costList/*[not(name() = name(/Defs/ThingDef[defName][1]/costList/*))])' "$file"
            [ "$output" -ge 1 ]
        fi
        # A line without a Master pattern has no third def.
        if [ -n "$master" ]; then
            [ "$master" -eq $((standard * 3)) ]
        fi
        checked=$((checked + 1))
    done
    [ "$checked" -ge 3 ]
}

@test "a projectile with the mod's prefix is one this mod defines" {
    # A gun whose defaultProjectile names a def that does not exist is valid
    # XML. Vanilla's own bullets carry no prefix and are not checked here.
    local projectile checked=0
    while read -r projectile; do
        run bash -c "grep -rl '<defName>$projectile</defName>' '$WEAPONS' | wc -l"
        [ "$output" = "1" ]
        checked=$((checked + 1))
    done < <(grep -rho '<defaultProjectile>Glittermatter_[^<]*' "$WEAPONS" | sed 's/<defaultProjectile>//' | sort -u)
    [ "$checked" -ge 1 ]
}

@test "an extra damage with the mod's prefix is a damage def this mod defines" {
    # A projectile whose extra damage names a def that does not exist is valid
    # XML, and the hit then does only its main damage.
    local damage checked=0
    while read -r damage; do
        run bash -c "grep -rl '<defName>$damage</defName>' '$DEFS/DamageDefs' | wc -l"
        [ "$output" = "1" ]
        checked=$((checked + 1))
    done < <(xmllint --xpath '//extraDamages/li/def/text()' "$WEAPONS"/*.xml 2>/dev/null | grep '^Glittermatter_' | sort -u)
    [ "$checked" -ge 1 ]
}

@test "a projectile's damage type with the mod's prefix is a damage def this mod defines" {
    local damage checked=0
    while read -r damage; do
        run bash -c "grep -rl '<defName>$damage</defName>' '$DEFS/DamageDefs' | wc -l"
        [ "$output" = "1" ]
        checked=$((checked + 1))
    done < <(xmllint --xpath '//projectile/damageDef/text()' "$WEAPONS"/*.xml 2>/dev/null | grep '^Glittermatter_' | sort -u)
    [ "$checked" -ge 2 ]
}

@test "HESH is ranged blunt damage, and a net is blunt damage that is not" {
    # Vanilla's Blunt is a mêlée type and is not flagged as ranged; a round
    # that deals it directly inherits that. Both types hang off vanilla's
    # BluntBase so that they stay blunt in every other respect.
    local file="$DEFS/DamageDefs"
    run xp 'string(/Defs/DamageDef[defName="Glittermatter_HESH"]/@ParentName)' "$file/HESH.xml"
    [ "$output" = "BluntBase" ]
    run xp 'string(/Defs/DamageDef[defName="Glittermatter_HESH"]/isRanged)' "$file/HESH.xml"
    [ "$output" = "true" ]

    run xp 'string(/Defs/DamageDef[defName="Glittermatter_Net"]/@ParentName)' "$file/Net.xml"
    [ "$output" = "BluntBase" ]
    run xp 'count(/Defs/DamageDef[defName="Glittermatter_Net"]/isRanged)' "$file/Net.xml"
    [ "$output" = "0" ]

    # The Thumper deals the one and the Prayer the other.
    run xp 'string(/Defs/ThingDef[defName="Glittermatter_Bullet_Thumper"]/projectile/damageDef)' "$WEAPONS/Projectiles.xml"
    [ "$output" = "Glittermatter_HESH" ]
    run xp 'string(/Defs/ThingDef[defName="Glittermatter_Bullet_Prayer"]/projectile/damageDef)' "$WEAPONS/Projectiles.xml"
    [ "$output" = "Glittermatter_Net" ]
}
