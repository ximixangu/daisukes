# Swap. Every #every seconds the players trade places in random pairs; whoever is left without a partner (alone, the
# odd one out or, with #same_dim, the only one in their dimension) trades places with a random mob nearby. #warn
# seconds before, the pairs are made and announced (round, warn); at 0 they trade (go, trade). daisukes.swap_pair
# holds the pair's number, on both partners (players or mobs), and is cleared every round
scoreboard objectives add daisukes.swap dummy
scoreboard objectives add daisukes.swap_pair dummy

# ================================ SETTINGS ================================
# Seconds between swaps
scoreboard players set #every daisukes.swap 20
# Seconds until the first one
scoreboard players set #first daisukes.swap 10
# Seconds of warning before each one: the partner glows and their name shows up on screen. 0: no warning
scoreboard players set #warn daisukes.swap 3
# 1: only with players in your own dimension. 0: with any player, wherever they are (Nether, End...)
scoreboard players set #same_dim daisukes.swap 0
# Whoever has no player to pair with gets a mob between #near and #far blocks away
scoreboard players set #near daisukes.swap 4
scoreboard players set #far daisukes.swap 32
# ==========================================================================

execute if score #every daisukes.swap matches ..4 run scoreboard players set #every daisukes.swap 5
execute if score #every daisukes.swap matches 3601.. run scoreboard players set #every daisukes.swap 3600
execute if score #warn daisukes.swap matches ..-1 run scoreboard players set #warn daisukes.swap 0
# The warning has to fit before each swap (#warn < #every) and before the first one (#first > #warn)
scoreboard players operation #max daisukes.swap = #every daisukes.swap
scoreboard players remove #max daisukes.swap 1
scoreboard players operation #warn daisukes.swap < #max daisukes.swap
scoreboard players operation #min daisukes.swap = #warn daisukes.swap
scoreboard players add #min daisukes.swap 1
scoreboard players operation #first daisukes.swap > #min daisukes.swap
execute if score #first daisukes.swap matches 3601.. run scoreboard players set #first daisukes.swap 3600
execute unless score #same_dim daisukes.swap matches 0..1 run scoreboard players set #same_dim daisukes.swap 0
execute if score #near daisukes.swap matches ..-1 run scoreboard players set #near daisukes.swap 0
execute if score #near daisukes.swap matches 129.. run scoreboard players set #near daisukes.swap 128
execute if score #far daisukes.swap matches 129.. run scoreboard players set #far daisukes.swap 128
scoreboard players operation #far daisukes.swap > #near daisukes.swap

scoreboard players set #20 daisukes.swap 20
scoreboard players operation #every_t daisukes.swap = #every daisukes.swap
scoreboard players operation #every_t daisukes.swap *= #20 daisukes.swap
scoreboard players operation #warn_t daisukes.swap = #warn daisukes.swap
scoreboard players operation #warn_t daisukes.swap *= #20 daisukes.swap
scoreboard players operation #t daisukes.swap = #first daisukes.swap
scoreboard players operation #t daisukes.swap *= #20 daisukes.swap

# For the macros (mob, warn)
data modify storage daisukes:swap arg set value {}
execute store result storage daisukes:swap arg.near int 1 run scoreboard players get #near daisukes.swap
execute store result storage daisukes:swap arg.far int 1 run scoreboard players get #far daisukes.swap
execute store result storage daisukes:swap arg.warn int 1 run scoreboard players get #warn daisukes.swap
