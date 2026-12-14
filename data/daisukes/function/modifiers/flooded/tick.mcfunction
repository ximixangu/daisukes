# Every 5 s a (lingering water) potion falls next to each player
scoreboard players add #timer daisukes.flooded 1
execute unless dimension minecraft:the_nether if score #timer daisukes.flooded matches 100.. run scoreboard players set #timer daisukes.flooded 0
execute if dimension minecraft:the_nether if score #timer daisukes.flooded matches 240.. run scoreboard players set #timer daisukes.flooded 0
execute if score #timer daisukes.flooded matches 0 as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/flooded/throw

# Where it broke (the potion's cloud) a water source stays
execute as @e[type=minecraft:area_effect_cloud,nbt={potion_contents: {potion: "minecraft:water_breathing"}}] at @s run function daisukes:modifiers/flooded/impact
