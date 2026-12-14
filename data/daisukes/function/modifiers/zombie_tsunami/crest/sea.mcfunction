# As the wave's player, where the rider fits, underwater. Only if the player is in water too (or in a boat): the
# nautilus doesn't leave the water, and from a lake it wouldn't reach anyone. Not within 12 blocks of any player
# either. A drowned on a zombie nautilus (nautilus)
execute unless function daisukes:modifiers/zombie_tsunami/crest/at_sea run return 0
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..12] run return 0
scoreboard players set #ok daisukes.zt 1
scoreboard players add #spawned daisukes.zt 1
function daisukes:modifiers/zombie_tsunami/crest/nautilus
