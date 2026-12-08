# Com a jugador, on es: li toca una mata de brots. La propera, d'aqui a entre #gap_min i #gap_max ticks
execute store result score #r daisukes.plant run random value 0..1000000
scoreboard players operation #r daisukes.plant %= #gap_span daisukes.plant
scoreboard players operation @s daisukes.plant = #gap_min daisukes.plant
scoreboard players operation @s daisukes.plant += #r daisukes.plant

# En pacific no surt res (i els creepers no hi viuen)
execute if score #diff daisukes.plant matches 0 run return 0

# Quants: #patch, un mes cada #grow mates, com a molt #patch_max. I nomes els que hi capiguen: brots arrelats i jardi
# sencer a 48 blocs, per sota dels topalls
scoreboard players operation #left daisukes.plant = @s daisukes.plant_n
scoreboard players operation #left daisukes.plant /= #grow daisukes.plant
scoreboard players operation #left daisukes.plant += #patch daisukes.plant
scoreboard players operation #left daisukes.plant < #patch_max daisukes.plant
execute store result score #n daisukes.plant if entity @e[type=minecraft:creeper,tag=daisukes.plant_root,distance=..48]
scoreboard players operation #room daisukes.plant = #roots_max daisukes.plant
scoreboard players operation #room daisukes.plant -= #n daisukes.plant
scoreboard players operation #left daisukes.plant < #room daisukes.plant
execute store result score #n daisukes.plant if entity @e[type=minecraft:creeper,tag=daisukes.plant,distance=..48]
scoreboard players operation #room daisukes.plant = #garden_max daisukes.plant
scoreboard players operation #room daisukes.plant -= #n daisukes.plant
scoreboard players operation #left daisukes.plant < #room daisukes.plant
execute if score #left daisukes.plant matches ..0 run return 0

# On: raigs des dels ulls (patch/aim) fins a trobar lloc. Si no n'hi ha enlloc, aquesta vegada no surt
scoreboard players set #found daisukes.plant 0
scoreboard players set #tries daisukes.plant 0
function daisukes:modifiers/power_plants/patch/aim
execute if score #found daisukes.plant matches 1 run scoreboard players add @s daisukes.plant_n 1
