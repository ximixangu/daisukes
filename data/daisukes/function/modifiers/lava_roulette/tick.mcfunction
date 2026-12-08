# Each roll: the roulette picks a block, warns for 3 s and every block of that type burns for 12 s. Then rest.
#   #phase: 0 rest | 1 roulette | 2 warning | 3 burning       #t: ticks left in the phase
scoreboard players remove #t daisukes.lava 1

execute if score #phase daisukes.lava matches 0 if score #round daisukes.lava matches 0 run function daisukes:modifiers/lava_roulette/intro
execute if score #phase daisukes.lava matches 0 if score #t daisukes.lava matches ..0 run function daisukes:modifiers/lava_roulette/spin_start
execute if score #phase daisukes.lava matches 1 run function daisukes:modifiers/lava_roulette/spin
execute if score #phase daisukes.lava matches 2 run function daisukes:modifiers/lava_roulette/warn
execute if score #phase daisukes.lava matches 3 run function daisukes:modifiers/lava_roulette/burn
