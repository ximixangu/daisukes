# On es el mob que apareix (el mes proper al jugador, si n'apareixen uns quants): un cop sec i, alhora, un crit triat
# a l'atzar entre tres, mai el mateix que a l'ensurt anterior. Ho sent tothom qui sigui a prop, des d'on es el mob
execute store result score #v daisukes.sp run random value 1..3
execute if score #v daisukes.sp = #last daisukes.sp run scoreboard players add #v daisukes.sp 1
execute if score #v daisukes.sp matches 4 run scoreboard players set #v daisukes.sp 1
scoreboard players operation #last daisukes.sp = #v daisukes.sp
playsound minecraft:entity.zombie.attack_iron_door master @a[distance=..32] ~ ~1 ~ 2 0.6
execute if score #v daisukes.sp matches 1 run playsound minecraft:entity.fox.screech master @a[distance=..32] ~ ~1 ~ 2 0.5
execute if score #v daisukes.sp matches 2 run playsound minecraft:entity.enderman.scream master @a[distance=..32] ~ ~1 ~ 2 0.7
execute if score #v daisukes.sp matches 3 run playsound minecraft:entity.fox.screech master @a[distance=..32] ~ ~1 ~ 2 0.8
