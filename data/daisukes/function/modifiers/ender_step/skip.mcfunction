# Macro {far, ox, oz}, as a player: looks for a landing spot far blocks beyond the stepped block (direction dir).
# They land in the middle sideways and just inside (0.3 from the edge): with the whole body in, not half inside a wall,
# and without gaining free distance
$scoreboard players set #steps daisukes.ender_step $(far)
scoreboard players set #h daisukes.ender_step 0
$execute align xyz positioned ~0.5 ~ ~0.5 positioned ~$(ox) ~ ~$(oz) run function daisukes:modifiers/ender_step/path with storage daisukes:ender_step dir
