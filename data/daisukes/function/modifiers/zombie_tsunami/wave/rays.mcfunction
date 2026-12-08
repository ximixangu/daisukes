# Com a jugador, on es: busca lloc al llarg dels 8 passadissos que surten d'ell, en les direccions de la rosa dels vents
# (com les galeries i les mines, que es caven en linia recta), comencant per una a l'atzar (rays_loop), per si es en
# una galeria o una mina on a l'atzar no es troba res. Es queda amb la primera direccio on n'hi ha (#ray)
execute store result score #ray daisukes.zt run random value 0..7
scoreboard players operation #ray daisukes.zt *= #45 daisukes.zt
scoreboard players set #rays daisukes.zt 8
function daisukes:modifiers/zombie_tsunami/wave/rays_loop
