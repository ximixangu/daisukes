# Com a jugador, on es, sense cap direccio amb lloc per a un front (aim): hi ha lloc a qualsevol banda, a 10-18 blocs?
# (wave/around en mode prova, 3 intents). Si no, aquesta onada no vindra (-2)
scoreboard players set #ok daisukes.zt 0
scoreboard players set #tries daisukes.zt 3
function daisukes:modifiers/zombie_tsunami/wave/around
execute if score #ok daisukes.zt matches 0 run scoreboard players set @s daisukes.zt_dir -2
