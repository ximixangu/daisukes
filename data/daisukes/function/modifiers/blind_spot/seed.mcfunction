# As a player: one charge 6-16 blocks away in any direction. Returns 1 if placed, 0 if it didn't fit and -1 if there
# are already #cap within 16 blocks
execute store result score #n daisukes.bspot if entity @e[type=minecraft:marker,tag=daisukes.bspot,distance=..16]
execute if score #n daisukes.bspot >= #cap daisukes.bspot run return -1
execute store result score #yaw daisukes.bspot run random value 0..359
execute store result score #d daisukes.bspot run random value 6..16
scoreboard players set #placed daisukes.bspot 0
summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.bspot_probe"]}
execute as @e[type=minecraft:marker,tag=daisukes.bspot_probe] run function daisukes:modifiers/blind_spot/probe
return run scoreboard players get #placed daisukes.bspot
