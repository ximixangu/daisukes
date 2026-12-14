# Every second (tick)
scoreboard players set #sec daisukes.plant 0
execute store result score #diff daisukes.plant run difficulty

# Garden from a previous activation (they were in unloaded chunks and have no size): they wilt
execute as @e[type=minecraft:creeper,tag=daisukes.plant] unless score @s daisukes.plant_s = @s daisukes.plant_s at @s run function daisukes:modifiers/power_plants/wilt

# Normal creepers within 64 blocks of a player in survival or adventure: they join the garden (adopt)
execute at @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] as @e[type=minecraft:creeper,tag=!daisukes.plant,tag=!daisukes.plant_skip,distance=..64] run function daisukes:modifiers/power_plants/adopt

# Charged by lightning (or by Overcharge), or no longer charged: they take the right radius again (grow/stage)
execute as @e[type=minecraft:creeper,tag=daisukes.plant_grown,tag=!daisukes.plant_charged,scores={daisukes.plant_g=1..}] if data entity @s {powered: true} run function daisukes:modifiers/power_plants/grow/charge
execute as @e[type=minecraft:creeper,tag=daisukes.plant_charged] unless data entity @s {powered: true} run function daisukes:modifiers/power_plants/grow/charge

# Uprooted ones that lost the luck effect (the one that tells they exploded): they get it back
execute as @e[type=minecraft:creeper,tag=daisukes.plant_grown,scores={daisukes.plant_g=1..},predicate=!daisukes:power_plants/lucky] run function daisukes:modifiers/power_plants/grow/luck
