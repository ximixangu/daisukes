# Reward of the king/strike advancement: as the player who just hit a protected monster (melee or with an arrow).
# Which one? The one with HurtTime 10 (this very tick's hit)
advancement revoke @s only daisukes:king/strike
execute unless data storage daisukes:state {active: ["king"]} run return 0
execute as @e[scores={daisukes.king_sub=1..},distance=..64,nbt={HurtTime: 10s}] at @s run function daisukes:modifiers/king/court/clang
execute unless score @s daisukes.king matches 1.. run function daisukes:modifiers/king/player/tip
