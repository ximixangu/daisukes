# Cada segon (tick)
scoreboard players set #sec daisukes.plant 0
execute store result score #diff daisukes.plant run difficulty

# Del jardi d'una activacio anterior (eren en chunks sense carregar i no tenen mida): es marceixen
execute as @e[type=minecraft:creeper,tag=daisukes.plant] unless score @s daisukes.plant_s = @s daisukes.plant_s at @s run function daisukes:modifiers/power_plants/wilt

# Creepers normals a menys de 64 blocs d'un jugador en supervivencia o aventura: entren al jardi (adopt)
execute at @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] as @e[type=minecraft:creeper,tag=!daisukes.plant,tag=!daisukes.plant_skip,distance=..64] run function daisukes:modifiers/power_plants/adopt

# Carregats per un llamp (o per Overcharge), o que ja no ho estan: tornen a agafar el radi que toca (grow/stage)
execute as @e[type=minecraft:creeper,tag=daisukes.plant_grown,tag=!daisukes.plant_charged,scores={daisukes.plant_g=1..}] if data entity @s {powered: true} run function daisukes:modifiers/power_plants/grow/charge
execute as @e[type=minecraft:creeper,tag=daisukes.plant_charged] unless data entity @s {powered: true} run function daisukes:modifiers/power_plants/grow/charge

# Arrencats que han perdut l'efecte luck (el que fa saber que han esclatat): el tornen a tenir
execute as @e[type=minecraft:creeper,tag=daisukes.plant_grown,scores={daisukes.plant_g=1..},predicate=!daisukes:power_plants/lucky] run function daisukes:modifiers/power_plants/grow/luck
