# As a player (not spectator), where they are. Exposure (daisukes.covid) goes up every tick by the nearest mob: 1 within
# 10 blocks, 2 within 5 and 4 within 1.5. With no mob within 10 blocks it goes down 2. At 40 (1 s at 5 blocks) nausea,
# and every 200 (5 s) one more wither level, up to VI: above that the wither doesn't change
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
