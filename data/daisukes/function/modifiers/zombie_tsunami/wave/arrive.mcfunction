# Com a jugador, on es: arriba la seva onada. La seguent, d'aqui a #gap_min-#gap_max ticks
execute store result score @s daisukes.zt run random value 0..999999
scoreboard players operation @s daisukes.zt %= #gap_span daisukes.zt
scoreboard players operation @s daisukes.zt += #gap_min daisukes.zt

# Si no hi havia on posar-se quan es va triar d'on vindria (-2, wave/aim), aquesta no ve. En pacific no hi ha zombis
execute if score @s daisukes.zt_dir matches -2 run return 0
execute store result score #diff daisukes.zt run difficulty
execute if score #diff daisukes.zt matches 0 run return 0

# Quants: la primera onada en porta #size, cada onada #grow mes, fins a #size_max (al Nether, els #n_...). I nomes fins
# a omplir l'horda: #horde_max zombis de les onades (de qualsevol jugador) a 48 blocs seus
scoreboard players add @s daisukes.zt_n 0
scoreboard players operation #base daisukes.zt = #size daisukes.zt
scoreboard players operation #step daisukes.zt = #grow daisukes.zt
scoreboard players operation #max daisukes.zt = #size_max daisukes.zt
scoreboard players operation #room daisukes.zt = #horde_max daisukes.zt
execute if dimension minecraft:the_nether run function daisukes:modifiers/zombie_tsunami/wave/nether_sizes
scoreboard players operation #count daisukes.zt = @s daisukes.zt_n
scoreboard players operation #count daisukes.zt *= #step daisukes.zt
scoreboard players operation #count daisukes.zt += #base daisukes.zt
scoreboard players operation #count daisukes.zt < #max daisukes.zt
execute store result score #near daisukes.zt if entity @e[tag=daisukes.zt,distance=..48]
scoreboard players operation #room daisukes.zt -= #near daisukes.zt
scoreboard players operation #count daisukes.zt < #room daisukes.zt
execute if score #count daisukes.zt matches ..0 run return 0

# Surten (spawn). Si n'ha arribat algun, la seguent onada sera mes gran
scoreboard players set #spawned daisukes.zt 0
tag @s add daisukes.zt_me
function daisukes:modifiers/zombie_tsunami/wave/spawn
tag @s remove daisukes.zt_me
execute if score #spawned daisukes.zt matches 1.. run scoreboard players add @s daisukes.zt_n 1
