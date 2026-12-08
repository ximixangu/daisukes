# Macro {s, h}: si a l'altura h (el cap a la mida nova) no hi ha res que l'ofegui, creix fins a la mida s (torna 1). Si
# no, es queda com esta (torna 0) i ho torna a provar la proxima vegada, potser en un altre lloc
$execute unless block ~ ~$(h) ~ #daisukes:power_plants/room run return 0
$attribute @s minecraft:scale base set $(s)
return 1
