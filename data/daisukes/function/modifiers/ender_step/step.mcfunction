# At the destination column, at height #h (relative to the starting feet).
# Free: goes down to the ground
execute if predicate daisukes:ender_step/open run return run function daisukes:modifiers/ender_step/down

# A block: climbs on top of it, if there's room
scoreboard players add #h daisukes.ender_step 1
execute positioned ~ ~1 ~ if predicate daisukes:ender_step/open run function daisukes:modifiers/ender_step/down
