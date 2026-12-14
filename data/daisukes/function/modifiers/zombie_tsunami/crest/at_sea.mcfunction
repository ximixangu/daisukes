# Is the wave's player (tag daisukes.zt_me) in water or in a boat? 1 if so, fails if not
execute as @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] at @s if block ~ ~ ~ #daisukes:zombie_tsunami/swim run return 1
execute as @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] on vehicle if entity @s[type=#daisukes:zombie_tsunami/boat] run return 1
return fail
