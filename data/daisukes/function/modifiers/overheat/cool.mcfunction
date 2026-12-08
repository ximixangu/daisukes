# As a hot player touching water, at their feet. The bar goes down and a wisp of steam rises
scoreboard players operation @s daisukes.heat -= #cool daisukes.heat
particle minecraft:white_smoke ~ ~1.1 ~ 0.2 0.25 0.2 0.01 1
execute if score @s daisukes.heat matches ..0 run function daisukes:modifiers/overheat/cooled
