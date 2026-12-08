# As the jumping mob, at its feet. Like util/teleport (the chorus fruit), but for mobs: up to 10 random columns between
# #near and #far blocks away, going down through empty space only (never through rock: from inside a cave it won't
# get out) and where the mob fits (tall and wide: #daisukes:ender_mobs/tall and wide). Water mobs (#minecraft:aquatic)
# look for water; the rest for solid ground and, if they're in water and find none, water. Sets #done to 1 if it jumped
scoreboard players set #done daisukes.em 0
# Each column is checked from 1 block above the feet; in water, from 2 (so it can get out onto the shore)
scoreboard players set #up daisukes.em 1
execute if predicate daisukes:ender_mobs/in_water run scoreboard players set #up daisukes.em 2
execute store result storage daisukes:ender_mobs at.up int 1 run scoreboard players get #up daisukes.em
scoreboard players set #tall daisukes.em 0
execute if entity @s[type=#daisukes:ender_mobs/tall] run scoreboard players set #tall daisukes.em 1
scoreboard players set #wide daisukes.em 0
execute if entity @s[type=#daisukes:ender_mobs/wide] run scoreboard players set #wide daisukes.em 1
scoreboard players set #mode daisukes.em 0
execute if entity @s[type=#minecraft:aquatic] run scoreboard players set #mode daisukes.em 1
scoreboard players set #tries daisukes.em 10
function daisukes:modifiers/ender_mobs/tp/try
execute if score #done daisukes.em matches 1 run return 1
execute if score #mode daisukes.em matches 1 run return fail
execute unless predicate daisukes:ender_mobs/in_water run return fail
scoreboard players set #mode daisukes.em 1
scoreboard players set #tries daisukes.em 10
function daisukes:modifiers/ender_mobs/tp/try
