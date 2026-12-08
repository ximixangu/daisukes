# Com a zombi (o muntura) de l'horda, on es: s'ha acabat el tsunami i es marceix. Un zombi vilata que estan curant
# (ConversionTime) no: deixa l'horda i acaba de curar-se, com sempre
execute if entity @s[type=minecraft:zombie_villager,nbt=!{ConversionTime: -1}] run return run tag @s remove daisukes.zt
particle minecraft:large_smoke ~ ~0.8 ~ 0.3 0.5 0.3 0.02 8
kill @s
