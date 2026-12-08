# As a player who just cooled down completely in water. If they entered hot, a soft chime (only they hear it)
scoreboard players set @s daisukes.heat 0
execute if score @s daisukes.heat_w matches 2 run playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 0.5 1.5
scoreboard players set @s daisukes.heat_w 1
