# Reward of the place advancement: this player just placed a block with nothing below (air, water, grass...).
# It can fire again. The where advancement records exactly where, and it's searched when the click ends (the used
# advancement) or, failing that, next tick. A marker at the feet keeps the player's number, their look and each hand
advancement revoke @s only daisukes:falling_blocks/place
# If another one wasn't searched yet, the distances get mixed: both are searched with the click's look
execute if entity @s[tag=daisukes.falling_placing] run tag @s add daisukes.falling_many
tag @s add daisukes.falling_placing
summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.falling_look", "daisukes.falling_new"]}
tp @e[type=minecraft:marker,tag=daisukes.falling_new,limit=1] ~ ~ ~ ~ ~
scoreboard players operation @e[type=minecraft:marker,tag=daisukes.falling_new,limit=1] daisukes.falling = @s daisukes.falling
data modify entity @e[type=minecraft:marker,tag=daisukes.falling_new,limit=1] data.main.block set from entity @s SelectedItem.id
data modify entity @e[type=minecraft:marker,tag=daisukes.falling_new,limit=1] data.off.block set from entity @s equipment.offhand.id
tag @e[type=minecraft:marker,tag=daisukes.falling_new] remove daisukes.falling_new
