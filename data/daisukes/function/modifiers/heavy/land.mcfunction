# As the player, at their feet, right after falling far enough (#n: hundredths of a block below where they jumped).
# If they stand on no block (a boat, a mob...), nothing
scoreboard players set #do daisukes.weight 0
scoreboard players set #cols daisukes.weight 0
function daisukes:modifiers/heavy/feet
execute if score #cols daisukes.weight matches 0 run return 0

# Chain: at most #chain hits in a row, and only if the previous was recent (#window). Otherwise this is the first
execute unless score @s daisukes.weight_last = @s daisukes.weight_last run scoreboard players set @s daisukes.weight_hits 0
scoreboard players operation #since daisukes.weight = #now daisukes.weight
scoreboard players operation #since daisukes.weight -= @s daisukes.weight_last
execute if score #since daisukes.weight > #window daisukes.weight run scoreboard players set @s daisukes.weight_hits 0
execute if score @s daisukes.weight_hits >= #chain daisukes.weight run return run scoreboard players set @s daisukes.weight_hits 0
scoreboard players add @s daisukes.weight_hits 1
scoreboard players operation @s daisukes.weight_last = #now daisukes.weight
scoreboard players operation #hits daisukes.weight = @s daisukes.weight_hits

# As many blocks sink as you fell (at most #depth), at every block you stand on (a marker on each)
scoreboard players operation #left daisukes.weight = #depth daisukes.weight
scoreboard players operation #left daisukes.weight *= #100 daisukes.weight
execute if score #n daisukes.weight < #left daisukes.weight run scoreboard players operation #left daisukes.weight = #n daisukes.weight
scoreboard players set #do daisukes.weight 1
scoreboard players set #cols daisukes.weight 0
function daisukes:modifiers/heavy/feet
execute as @e[type=minecraft:marker,tag=daisukes.weight_col] at @s run function daisukes:modifiers/heavy/column
# On the first hit the surroundings open where you landed; on the last of the chain, at the bottom, where you'll end up
execute if score #hits daisukes.weight matches 1 as @e[type=minecraft:marker,tag=daisukes.weight_col] at @s positioned ~ ~1 ~ run function daisukes:modifiers/heavy/ring
execute if score #hits daisukes.weight = #chain daisukes.weight as @e[type=minecraft:marker,tag=daisukes.weight_bot] at @s run function daisukes:modifiers/heavy/ring
kill @e[type=minecraft:marker,tag=daisukes.weight_col]
kill @e[type=minecraft:marker,tag=daisukes.weight_bot]

# Dry hit. What breaks drops nothing (except container contents, which have Age 1)
function daisukes:modifiers/heavy/sound with storage daisukes:weight sound
execute positioned ~-3 ~-66 ~-3 run kill @e[type=minecraft:item,dx=6,dy=68,dz=6,nbt={Age: 0s}]
execute positioned ~-3 ~-66 ~-3 run kill @e[type=minecraft:experience_orb,dx=6,dy=68,dz=6,nbt={Age: 0s}]

# If you still stand on something (a protected block), you don't fall: the chain ends
scoreboard players set #do daisukes.weight 0
scoreboard players set #cols daisukes.weight 0
function daisukes:modifiers/heavy/feet
execute if score #cols daisukes.weight matches 1.. run scoreboard players set @s daisukes.weight_hits 0
