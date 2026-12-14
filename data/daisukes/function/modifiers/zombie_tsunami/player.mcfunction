# As a living player (survival or adventure), where they are. Countdown to their wave: with #warn ticks left, where
# it comes from is picked and the groans start (wave/warn), at #bang the door slams (wave/rumble) and at 0 it arrives
# (wave/arrive)
execute unless score @s daisukes.zt matches ..2147483647 run function daisukes:modifiers/zombie_tsunami/wave/start
scoreboard players remove @s daisukes.zt 1
execute if score @s daisukes.zt = #warn daisukes.zt run function daisukes:modifiers/zombie_tsunami/wave/warn
execute if score @s daisukes.zt = #bang daisukes.zt run function daisukes:modifiers/zombie_tsunami/wave/rumble
execute if score @s daisukes.zt matches ..0 run function daisukes:modifiers/zombie_tsunami/wave/arrive
