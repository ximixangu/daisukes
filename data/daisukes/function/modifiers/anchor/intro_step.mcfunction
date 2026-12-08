# As a block of an intro chain: waits its turn, rises, holds 1 s and sinks
scoreboard players remove @s daisukes.anchor_t 1
execute if score @s daisukes.anchor_t matches 0 run function daisukes:modifiers/anchor/intro_up
execute if score @s daisukes.anchor_t matches -20 run function daisukes:modifiers/anchor/intro_down
execute if score @s daisukes.anchor_t matches ..-30 run function daisukes:modifiers/anchor/remove
