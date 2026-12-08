# Phase 1: someone holds the potato. Phase 0: truce until a new one comes
execute if score #phase daisukes.potato2 matches 1 run function daisukes:modifiers/hot_potato/held
execute if score #phase daisukes.potato2 matches 0 if score #time daisukes.potato2 matches ..0 run function daisukes:modifiers/hot_potato/spawn
execute if score #phase daisukes.potato2 matches 0 run scoreboard players remove #time daisukes.potato2 1

scoreboard players reset @a daisukes.potato2_hit
