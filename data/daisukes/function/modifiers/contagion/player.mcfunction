# As a player (not spectator), where they are. Exposure (daisukes.contagion) goes up every tick by the nearest mob:
# 1 within 10 blocks, 2 within 5 and 4 within 1.5. With no mob within 10 blocks it goes down 2. At 40 (1 s at 5
# blocks) nausea, and every 200 (5 s) one more wither level, up to VI: above that the wither doesn't change
scoreboard players set #rate daisukes.contagion -2
execute if entity @e[type=!minecraft:player,tag=!daisukes.jeb_sheep,type=!#daisukes:non_mob,distance=..10] run scoreboard players set #rate daisukes.contagion 1
execute if entity @e[type=!minecraft:player,tag=!daisukes.jeb_sheep,type=!#daisukes:non_mob,distance=..5] run scoreboard players set #rate daisukes.contagion 2
execute if entity @e[type=!minecraft:player,tag=!daisukes.jeb_sheep,type=!#daisukes:non_mob,distance=..1.5] run scoreboard players set #rate daisukes.contagion 4
scoreboard players operation @s daisukes.contagion += #rate daisukes.contagion
execute if score @s daisukes.contagion matches ..-1 run scoreboard players set @s daisukes.contagion 0
execute if score @s daisukes.contagion matches 1201.. run scoreboard players set @s daisukes.contagion 1200

execute if score @s daisukes.contagion matches 40.. run effect give @s minecraft:nausea 4 0 true
scoreboard players operation #l daisukes.contagion = @s daisukes.contagion
scoreboard players operation #l daisukes.contagion /= #200 daisukes.contagion
scoreboard players add @s daisukes.contagion_w 0
execute unless score #l daisukes.contagion = @s daisukes.contagion_w run function daisukes:modifiers/contagion/wither
execute if score #l daisukes.contagion matches 1.. unless predicate daisukes:contagion/wither_left run function daisukes:modifiers/contagion/wither
