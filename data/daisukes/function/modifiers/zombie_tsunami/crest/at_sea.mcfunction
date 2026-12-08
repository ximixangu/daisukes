# El jugador de l'onada (tag daisukes.zt_me) es a l'aigua o va en barca? 1 si, falla si no
execute as @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] at @s if block ~ ~ ~ #daisukes:zombie_tsunami/swim run return 1
execute as @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] on vehicle if entity @s[type=#daisukes:zombie_tsunami/boat] run return 1
return fail
