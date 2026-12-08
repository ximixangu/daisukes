# As a box (blue or red), at its origin, every tick: countdown, a warning at 3, 2 and 1 s and, in the last second, the
# edges blink
scoreboard players remove @s daisukes.we_t 1
scoreboard players add #live daisukes.we 1
execute if score @s daisukes.we_t matches 60 run function daisukes:modifiers/world_edit/box/beep with storage daisukes:world_edit config.fx
execute if score @s daisukes.we_t matches 40 run function daisukes:modifiers/world_edit/box/beep with storage daisukes:world_edit config.fx
execute if score @s daisukes.we_t matches 20 run function daisukes:modifiers/world_edit/box/beep with storage daisukes:world_edit config.fx
execute if score @s daisukes.we_t matches 1..19 run function daisukes:modifiers/world_edit/box/blink
