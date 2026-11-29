# Com a jugador (no espectador), on es. L'exposicio (daisukes.covid) puja cada tick segons el mob mes proper: 1 a 10
# blocs, 2 a 5 i 4 a 1,5. Sense cap mob a 10 blocs, baixa 2. Amb 40 (1 s a 5 blocs) nausea, i cada 200 (5 s) un nivell
# mes de wither, fins al VI: mes amunt el wither ja no canvia
scoreboard players set #rate daisukes.covid -2
execute if entity @e[type=!minecraft:player,tag=!daisukes.jeb_sheep,type=!#daisukes:non_mob,distance=..10] run scoreboard players set #rate daisukes.covid 1
execute if entity @e[type=!minecraft:player,tag=!daisukes.jeb_sheep,type=!#daisukes:non_mob,distance=..5] run scoreboard players set #rate daisukes.covid 2
execute if entity @e[type=!minecraft:player,tag=!daisukes.jeb_sheep,type=!#daisukes:non_mob,distance=..1.5] run scoreboard players set #rate daisukes.covid 4
scoreboard players operation @s daisukes.covid += #rate daisukes.covid
execute if score @s daisukes.covid matches ..-1 run scoreboard players set @s daisukes.covid 0
execute if score @s daisukes.covid matches 1201.. run scoreboard players set @s daisukes.covid 1200

execute if score @s daisukes.covid matches 40.. run effect give @s minecraft:nausea 4 0 true
scoreboard players operation #l daisukes.covid = @s daisukes.covid
scoreboard players operation #l daisukes.covid /= #200 daisukes.covid
scoreboard players add @s daisukes.covid_w 0
execute unless score #l daisukes.covid = @s daisukes.covid_w run function daisukes:modifiers/covid/wither
execute if score #l daisukes.covid matches 1.. unless predicate daisukes:covid/wither_left run function daisukes:modifiers/covid/wither
