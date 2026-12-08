# Com a muntura del genet que acaba de sortir, on es: de l'horda (zt_mount; no corre mes, la porta el genet) i nova
# (zt_new, fins a done). Surt mirant el jugador de l'onada, en una bufada de fum. Si ja surt amb genet (com els que
# surten de nit), aquest genet es de l'horda (horde/join)
tag @s add daisukes.zt_mount
tag @s add daisukes.zt_new
rotate @s facing entity @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] eyes
execute on passengers run function daisukes:modifiers/zombie_tsunami/horde/join
particle minecraft:poof ~ ~1.2 ~ 0.6 0.8 0.6 0.02 24
