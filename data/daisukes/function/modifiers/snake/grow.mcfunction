# As a player who just ate: the tail grows #grow blocks, up to #max (it extends as they walk). Shown under the title,
# with two arcade notes
execute unless score @s daisukes.sn_len matches 1.. run scoreboard players operation @s daisukes.sn_len = #start daisukes.sn
scoreboard players operation @s daisukes.sn_len += #grow daisukes.sn
execute if score @s daisukes.sn_len > #max daisukes.sn run scoreboard players operation @s daisukes.sn_len = #max daisukes.sn
execute at @s run playsound minecraft:block.note_block.bit player @s ~ ~ ~ 0.8 1.5
execute at @s run playsound minecraft:block.note_block.bit player @s ~ ~ ~ 0.8 2
