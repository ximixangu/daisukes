scoreboard players add #clock daisukes.plant 1

# Sprout patches around each player in survival or adventure (not those on the death screen)
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] at @s run function daisukes:modifiers/power_plants/player

# Growth: sprouts, 1 % every #root_step ticks; uprooted ones, 1 % every #grow_step. Only those with a size: the
# ones from a previous activation (chunks that weren't loaded) have none and wilt (second)
scoreboard players operation #c daisukes.plant = #clock daisukes.plant
scoreboard players operation #c daisukes.plant %= #root_step daisukes.plant
execute if score #c daisukes.plant matches 0 as @e[type=minecraft:creeper,tag=daisukes.plant_root,scores={daisukes.plant_s=0..}] at @s run function daisukes:modifiers/power_plants/grow/root
scoreboard players operation #c daisukes.plant = #clock daisukes.plant
scoreboard players operation #c daisukes.plant %= #grow_step daisukes.plant
execute if score #c daisukes.plant matches 0 as @e[type=minecraft:creeper,tag=daisukes.plant_grown,scores={daisukes.plant_s=0..}] at @s run function daisukes:modifiers/power_plants/grow/over

# Explosions: the effect cloud a garden creeper leaves when it explodes scatters gunpowder (boom/cloud). New ones only
execute as @e[type=minecraft:area_effect_cloud,tag=!daisukes.plant_cloud] at @s run function daisukes:modifiers/power_plants/boom/cloud

# Gunpowder grains: they fly, land and, if nobody picks them up, take root
execute as @e[type=minecraft:item,tag=daisukes.plant_seed] at @s run function daisukes:modifiers/power_plants/seed/tick

# Every second: difficulty, normal creepers joining the garden, charged by lightning, leftovers from before
scoreboard players add #sec daisukes.plant 1
execute if score #sec daisukes.plant matches 20.. run function daisukes:modifiers/power_plants/second
