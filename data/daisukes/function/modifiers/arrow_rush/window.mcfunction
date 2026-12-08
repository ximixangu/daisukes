# Double: if the second doesn't come in time, the pair starts over
scoreboard players remove @s daisukes.rush_n 1
execute if score @s daisukes.rush_n matches 2.. run return 0
playsound minecraft:block.note_block.hat master @s ~ ~ ~ 0.6 0.6
function daisukes:modifiers/arrow_rush/reset with storage daisukes:rush tmp
