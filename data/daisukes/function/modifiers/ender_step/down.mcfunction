# In a free block, at height #h (relative to the starting feet). Goes down to the ground.
# Too low: it would cause fall damage
execute if score #h daisukes.ender_step < #min daisukes.ender_step run return 0

# Water, portals, ladders and vines: stays there (no damage and no sudden fall)
execute if block ~ ~ ~ #daisukes:ender_step/stop run return run function daisukes:modifiers/ender_step/arrive

# Scaffolding below: stays on top (like walking on a platform, not inside)
execute if block ~ ~-1 ~ minecraft:scaffolding run return run function daisukes:modifiers/ender_step/arrive

# Empty below: one block lower (#h becomes the height of that block)
scoreboard players remove #h daisukes.ender_step 1
execute positioned ~ ~-1 ~ if predicate daisukes:ender_step/open run return run function daisukes:modifiers/ender_step/down

# Ground. If it's only a check (they walk there anyway), anything; if they jump, it must hold them
# (no lava, fire, cactus, fences...)
execute if score #probe daisukes.ender_step matches 1 run return run function daisukes:modifiers/ender_step/arrive
execute unless block ~ ~-1 ~ #daisukes:teleport/no_floor run function daisukes:modifiers/ender_step/arrive
