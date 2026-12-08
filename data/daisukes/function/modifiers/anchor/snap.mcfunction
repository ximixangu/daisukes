# The rings of the links just broken pop off (top to bottom)
execute as @e[type=minecraft:block_display,tag=daisukes.anchor_ring] if score @s daisukes.anchor_i > #links daisukes.anchor if score @s daisukes.anchor_i <= #before daisukes.anchor at @s run function daisukes:modifiers/anchor/pop
execute store result bossbar daisukes:anchor value run scoreboard players get #links daisukes.anchor
# And a spark goes down the chain: when it reaches the bottom, a link pops off the chained player's ankle (pulse)
scoreboard players operation #burst daisukes.anchor += #before daisukes.anchor
scoreboard players operation #burst daisukes.anchor -= #links daisukes.anchor
scoreboard players set #pulse daisukes.anchor 0
execute if score #links daisukes.anchor matches ..0 run function daisukes:modifiers/anchor/free
