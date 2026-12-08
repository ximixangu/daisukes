# Com a brot que acaba de sortir: la seva mida i fase, i mira cap al jugador mes proper
tag @s remove daisukes.plant_new
scoreboard players operation @s daisukes.plant_s = #seed_size daisukes.plant
scoreboard players set @s daisukes.plant_g 0
execute at @s facing entity @p[gamemode=!spectator] feet run tp @s ~ ~ ~ ~ 0
