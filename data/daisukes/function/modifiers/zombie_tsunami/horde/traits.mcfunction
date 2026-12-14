# Macro: the settings (activate: follow, speed). As a horde zombie: it breaks wooden doors (like any zombie that
# can, only on hard), sees you from farther away and runs faster (babies, which already run fast enough, don't)
data merge entity @s {CanBreakDoors: 1b}
$attribute @s minecraft:follow_range modifier add daisukes:tsunami $(follow) add_value
$execute unless predicate daisukes:zombie_tsunami/baby run attribute @s minecraft:movement_speed modifier add daisukes:tsunami $(speed) add_multiplied_total
