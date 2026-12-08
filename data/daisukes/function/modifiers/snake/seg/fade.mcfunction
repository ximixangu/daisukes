# As a shrinking segment: when the count ends, removed
scoreboard players remove @s daisukes.sn_t 1
execute if score @s daisukes.sn_t matches ..0 run kill @s
