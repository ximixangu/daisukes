# Pack actualitzat a mitja partida amb el modificador ja actiu: no s'havia fet l'activate
execute unless data storage daisukes:power_plants {ready: true} run function daisukes:modifiers/power_plants/activate

scoreboard players add #clock daisukes.plant 1

# Mates de brots al voltant de cada jugador en supervivencia o aventura (els que son a la pantalla de mort, no)
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] at @s run function daisukes:modifiers/power_plants/player

# Creixement: els brots, un 1 % cada #root_step ticks; els arrencats, un 1 % cada #grow_step. Nomes els que tenen mida:
# els d'una activacio anterior (chunks que no eren carregats) no en tenen i es marceixen (second)
scoreboard players operation #c daisukes.plant = #clock daisukes.plant
scoreboard players operation #c daisukes.plant %= #root_step daisukes.plant
execute if score #c daisukes.plant matches 0 as @e[type=minecraft:creeper,tag=daisukes.plant_root,scores={daisukes.plant_s=0..}] at @s run function daisukes:modifiers/power_plants/grow/root
scoreboard players operation #c daisukes.plant = #clock daisukes.plant
scoreboard players operation #c daisukes.plant %= #grow_step daisukes.plant
execute if score #c daisukes.plant matches 0 as @e[type=minecraft:creeper,tag=daisukes.plant_grown,scores={daisukes.plant_s=0..}] at @s run function daisukes:modifiers/power_plants/grow/over

# Esclats: el nuvol d'efectes que deixa un creeper del jardi quan esclata escampa polvora (boom/cloud). Nomes els nous
execute as @e[type=minecraft:area_effect_cloud,tag=!daisukes.plant_cloud] at @s run function daisukes:modifiers/power_plants/boom/cloud

# Grans de polvora: volen, cauen i, si ningu els agafa, arrelen
execute as @e[type=minecraft:item,tag=daisukes.plant_seed] at @s run function daisukes:modifiers/power_plants/seed/tick

# Cada segon: dificultat, creepers normals que entren al jardi, carregats per un llamp, restes d'abans
scoreboard players add #sec daisukes.plant 1
execute if score #sec daisukes.plant matches 20.. run function daisukes:modifiers/power_plants/second
