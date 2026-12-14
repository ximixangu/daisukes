# As a player, underwater, where a zombie fits: #kind 2. Within 10 blocks of any player, none comes out: no good.
# If it's good, #ok. In probe mode (#probe, wave/aim) only that is reported; if not, a drowned comes out (with
# whatever it carries, as always: now and then, a trident) and counts for the wave (#spawned)
scoreboard players set #kind daisukes.zt 2
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..10] run return 0
scoreboard players set #ok daisukes.zt 1
execute if score #probe daisukes.zt matches 1 run return 1
scoreboard players add #spawned daisukes.zt 1
execute summon minecraft:drowned run function daisukes:modifiers/zombie_tsunami/horde/join
