# Macro {n: points, fx: effect}. As a player, at their feet: n random points around (up to 6 blocks).
# Where there's a lava block, the effect fx/<fx> (heat, embers or steam). Done by a temporary marker (spots)
$scoreboard players set #n daisukes.lava $(n)
$data modify storage daisukes:lava curse.fx set value "$(fx)"
execute summon minecraft:marker run function daisukes:modifiers/lava_roulette/spots
