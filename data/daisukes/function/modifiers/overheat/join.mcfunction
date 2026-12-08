# As a player without a bar: they get a number and their own bar (only they see it). Starts cold
execute store result score @s daisukes.heat_id run scoreboard players add #ids daisukes.heat 1
execute store result storage daisukes:heat tmp.id int 1 run scoreboard players get @s daisukes.heat_id
function daisukes:modifiers/overheat/bar/create with storage daisukes:heat tmp

scoreboard players set @s daisukes.heat 0
scoreboard players set @s daisukes.heat_b 0
scoreboard players set @s daisukes.heat_w 0
scoreboard players set @s daisukes.heat_v -1
