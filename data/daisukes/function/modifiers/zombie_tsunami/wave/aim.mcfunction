# Com a jugador, on es: d'on li vindra l'onada (daisukes.zt_dir, en graus). Una direccio a l'atzar, a 90-270 graus de
# la de l'onada anterior (que no arribin sempre pel mateix costat), on a uns 20 blocs hi hagi terra (o aigua, a
# l'Overworld) per posar-s'hi. Se'n proven 4, en creu (aim_try). Si cap serveix (un penya-segat, una cova...), la
# d'un passadis on hi hagi lloc (rays: galeries, mines). Si tampoc, -1: l'onada arribara de tot arreu, si hi ha lloc
# a algun costat (aim_around). Si no n'hi ha enlloc (enfilat a 20 blocs del terra, per exemple), -2: no vindra
execute store result score #yaw daisukes.zt run random value 0..359
execute if score @s daisukes.zt_dir matches 0.. store result score #yaw daisukes.zt run random value 90..270
execute if score @s daisukes.zt_dir matches 0.. run scoreboard players operation #yaw daisukes.zt += @s daisukes.zt_dir
scoreboard players operation #yaw daisukes.zt %= #360 daisukes.zt
scoreboard players set @s daisukes.zt_dir -1
scoreboard players set #kind daisukes.zt 0
scoreboard players set #tries daisukes.zt 4
scoreboard players set #probe daisukes.zt 1
function daisukes:modifiers/zombie_tsunami/wave/aim_try
scoreboard players set #ok daisukes.zt 0
execute unless score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/rays
execute unless score @s daisukes.zt_dir matches 0.. if score #ok daisukes.zt matches 1 run scoreboard players operation @s daisukes.zt_dir = #ray daisukes.zt
execute unless score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/aim_around
scoreboard players set #probe daisukes.zt 0

# Veu dels gemecs: la dels que vindran. Zombis; ofegats si arriben per l'aigua, husks si arriben pel desert (si no se
# sap d'on, el desert es on ets tu) i porquins zombificats al Nether
scoreboard players set @s daisukes.zt_v 1
execute if score #kind daisukes.zt matches 2 run scoreboard players set @s daisukes.zt_v 2
execute if score #kind daisukes.zt matches 3 run scoreboard players set @s daisukes.zt_v 3
execute if score #kind daisukes.zt matches 0 if biome ~ ~ ~ minecraft:desert run scoreboard players set @s daisukes.zt_v 3
execute if dimension minecraft:the_nether run scoreboard players set @s daisukes.zt_v 4
