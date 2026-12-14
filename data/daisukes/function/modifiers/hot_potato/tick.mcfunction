# Phase 1: someone holds the potato. Phase 0: truce until a new one comes
execute if score #phase daisukes.hot_potato matches 1 run function daisukes:modifiers/hot_potato/held
execute if score #phase daisukes.hot_potato matches 0 if score #time daisukes.hot_potato matches ..0 run function daisukes:modifiers/hot_potato/spawn
execute if score #phase daisukes.hot_potato matches 0 run scoreboard players remove #time daisukes.hot_potato 1

scoreboard players reset @a daisukes.hot_potato_hit
