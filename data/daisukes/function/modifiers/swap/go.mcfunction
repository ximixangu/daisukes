# Time's up: each pair trades places (trade, from either of its players) and the countdown starts over. Then every
# number is cleared, also those of pairs that didn't happen and of whoever isn't loaded or online now (reset *)
scoreboard players operation #t daisukes.swap = #every_t daisukes.swap
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator,scores={daisukes.swap_pair=1..}] at @s run function daisukes:modifiers/swap/trade
scoreboard players reset * daisukes.swap_pair
