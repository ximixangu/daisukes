# Activat amb una versio anterior del datapack (sense els objectius d'ara): es prepara ara
execute unless data storage daisukes:zombie_tsunami {ready: 1b} run function daisukes:modifiers/zombie_tsunami/activate

# Onades: el compte enrere de cada jugador viu en supervivencia o aventura (en creatiu els zombis no ataquen)
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] at @s run function daisukes:modifiers/zombie_tsunami/player

# Cada segon: la gracia dels zombis nous, els que no saben on ets et troben i les muntures sense genet queden lliures
scoreboard players add #t daisukes.zt 1
execute if score #t daisukes.zt matches 20.. run function daisukes:modifiers/zombie_tsunami/second
