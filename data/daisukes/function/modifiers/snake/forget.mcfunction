# As a player who died or turned spectator: their tail disappears and, when they play again, they'll make a new one
# wherever they are (the length doesn't change)
scoreboard players set @s daisukes.sn_dead 0
scoreboard players operation #me daisukes.sn = @s daisukes.sn_id
execute as @e[type=minecraft:block_display,tag=daisukes.sn_seg,predicate=daisukes:snake/mine] run function daisukes:modifiers/snake/seg/retire
tag @s remove daisukes.sn_on
