# As a player with a partner, at them. The partner is whoever else has their number (in any dimension), as long as
# it's still there (not dead, gone or unloaded) and, if it's a player, not in creative or spectator. Each pair is done
# by whichever of its players comes first: the number is cleared here, so the other one no longer finds a partner
scoreboard players operation #p daisukes.swap = @s daisukes.swap_pair
scoreboard players reset @s daisukes.swap_pair
execute as @e[scores={daisukes.swap_pair=1..}] if score @s daisukes.swap_pair = #p daisukes.swap run tag @s add daisukes.swap_this
tag @e[type=minecraft:player,tag=daisukes.swap_this,gamemode=creative] remove daisukes.swap_this
tag @e[type=minecraft:player,tag=daisukes.swap_this,gamemode=spectator] remove daisukes.swap_this
execute unless entity @e[tag=daisukes.swap_this] run return 0

# A marker keeps this spot while the player goes to the partner's, then the partner comes here. A tp to a position
# keeps where each one is facing, and execute at gives the dimension as well
summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.swap_spot"]}
execute at @e[tag=daisukes.swap_this,limit=1] run tp @s ~ ~ ~
execute at @e[type=minecraft:marker,tag=daisukes.swap_spot,limit=1] run tp @e[tag=daisukes.swap_this,limit=1] ~ ~ ~
kill @e[type=minecraft:marker,tag=daisukes.swap_spot]

# Sparkles and a sound where each one arrives. Falls hurt as usual: whoever arrives in the air (the partner was
# jumping, flying or falling) falls from there
execute at @s run function daisukes:modifiers/swap/fx
execute at @e[tag=daisukes.swap_this,limit=1] run function daisukes:modifiers/swap/fx
tag @e[tag=daisukes.swap_this] remove daisukes.swap_this
