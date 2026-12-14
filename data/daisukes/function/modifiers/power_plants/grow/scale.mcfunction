# Macro {s, h}: if at height h (the head at the new size) there's nothing to suffocate it, it grows to size s
# (returns 1). If not, it stays as it is (returns 0) and tries again next time, maybe somewhere else
$execute unless block ~ ~$(h) ~ #daisukes:power_plants/room run return 0
$attribute @s minecraft:scale base set $(s)
return 1
