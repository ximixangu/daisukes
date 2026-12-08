# As a player who just placed a block (advancement living_earth/placed; usable things don't count)
advancement revoke @s only daisukes:living_earth/placed
execute unless data storage daisukes:state {active: ["living_earth"]} run return 0
execute unless entity @s[gamemode=!creative,gamemode=!spectator] run return 0
execute unless score @s daisukes.earth matches 1.. run function daisukes:modifiers/living_earth/join
# The where advancement records exactly where, and it's searched when the click ends (the used advancement) or, failing
# that, next tick. If another one wasn't searched yet, the distances get mixed: both are searched with the click's look
execute if entity @s[tag=daisukes.earth_placing] run tag @s add daisukes.earth_many
tag @s add daisukes.earth_placing
# A marker at the feet keeps the player's number, their look and each hand
summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.earth", "daisukes.earth_pend", "daisukes.earth_new"]}
tp @e[type=minecraft:marker,tag=daisukes.earth_new,limit=1] ~ ~ ~ ~ ~
scoreboard players operation @e[type=minecraft:marker,tag=daisukes.earth_new,limit=1] daisukes.earth = @s daisukes.earth
data modify entity @e[type=minecraft:marker,tag=daisukes.earth_new,limit=1] data.main.block set from entity @s SelectedItem.id
data modify entity @e[type=minecraft:marker,tag=daisukes.earth_new,limit=1] data.off.block set from entity @s equipment.offhand.id
tag @e[type=minecraft:marker,tag=daisukes.earth_new] remove daisukes.earth_new
