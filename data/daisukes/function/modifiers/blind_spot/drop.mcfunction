# Spot found: invisible charge, no warning. Never within 6 blocks of anyone (out of sneaking range) nor within 2 of
# another
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..6] run return 0
execute if entity @e[type=minecraft:marker,tag=daisukes.bspot,distance=..2] run return 0
summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.bspot"]}
scoreboard players set #placed daisukes.bspot 1
