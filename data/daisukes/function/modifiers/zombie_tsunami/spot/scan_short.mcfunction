# Com a jugador, al centre d'un bloc 3 per sobre de la seva alcada: baixa fins a 7 blocs buscant on pot sortir un
# zombi (scan). Per als passadissos (wave/ray_step)
scoreboard players set #s daisukes.zt 7
function daisukes:modifiers/zombie_tsunami/spot/scan
