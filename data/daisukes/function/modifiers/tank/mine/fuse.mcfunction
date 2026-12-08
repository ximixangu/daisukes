# As a lit mine, every tick: when the count reaches 0, it explodes (boom). Meanwhile it blinks with the others: red 2
# ticks (with a beep) and yellow 2 ticks
execute if score @s daisukes.tk matches ..0 run return run function daisukes:modifiers/tank/mine/boom
scoreboard players remove @s daisukes.tk 1
scoreboard players add #lit daisukes.tk 1
execute if score #c4 daisukes.tk matches 0 run function daisukes:modifiers/tank/mine/red
execute if score #c4 daisukes.tk matches 2 run data merge entity @s {block_state: {Name: "minecraft:yellow_concrete"}}
