# As a segment that just bit someone (red): after 6 ticks it goes back to the tail's color
scoreboard players remove @s daisukes.sn_t 1
execute if score @s daisukes.sn_t matches ..0 run function daisukes:modifiers/snake/seg/unflash with storage daisukes:snake config
