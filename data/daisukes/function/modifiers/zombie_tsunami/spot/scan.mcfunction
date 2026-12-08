# Com a jugador, a la posicio candidata (centre del bloc, a terra). Terra: dos blocs per on es pot passar i, a sota,
# terra ferma (predicate land). Aigua, nomes a l'Overworld: dos blocs d'aigua (predicate water). El primer que es
# troba baixant es el bo, sigui on sigui (land, water); si no, un bloc mes avall
execute if predicate daisukes:zombie_tsunami/land run return run function daisukes:modifiers/zombie_tsunami/spot/land
execute if predicate daisukes:zombie_tsunami/water unless dimension minecraft:the_nether unless dimension minecraft:the_end run return run function daisukes:modifiers/zombie_tsunami/spot/water
scoreboard players remove #s daisukes.zt 1
execute if score #s daisukes.zt matches 1.. positioned ~ ~-1 ~ run function daisukes:modifiers/zombie_tsunami/spot/scan
