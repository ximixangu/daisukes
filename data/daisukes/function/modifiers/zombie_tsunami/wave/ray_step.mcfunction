# As a player, at a point of the corridor (facing its direction). If it's already within 10 blocks of any player,
# that's it: none can come out here. If not, is there room in that column, a little above or below the player's
# height? (spot/scan, from 3 above to 3 below). If not, 2 blocks closer, up to #rs points
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..10] run return 0
execute align xyz positioned ~0.5 ~3 ~0.5 run function daisukes:modifiers/zombie_tsunami/spot/scan_short
execute if score #ok daisukes.zt matches 1 run return 1
scoreboard players remove #rs daisukes.zt 1
execute if score #rs daisukes.zt matches 1.. positioned ^ ^ ^-2 run function daisukes:modifiers/zombie_tsunami/wave/ray_step
