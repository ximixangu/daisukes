# Countdown to the next swap (#t, in ticks): the pairs and the warning #warn s before (round), a tick every second of
# the warning (count) and the swap at 0 (go)
scoreboard players remove #t daisukes.swap 1
execute if score #t daisukes.swap = #warn_t daisukes.swap run function daisukes:modifiers/swap/round
execute if score #t daisukes.swap matches 1.. if score #t daisukes.swap < #warn_t daisukes.swap run function daisukes:modifiers/swap/count
execute if score #t daisukes.swap matches ..0 run function daisukes:modifiers/swap/go
