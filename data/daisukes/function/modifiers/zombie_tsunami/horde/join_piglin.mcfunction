# Com a porqui zombificat de l'onada (Nether) que acaba de sortir, on es: es de l'horda i ja ve enfadat amb el jugador
# de l'onada (tag daisukes.zt_me) fins a #anger_end. Com sempre, quan el vegi cridara els del voltant. Surt mirant-lo,
# en una bufada de fum, i els adults corren una mica mes (traits_piglin)
tag @s add daisukes.zt
scoreboard players operation @s daisukes.zt_g = #grace daisukes.zt
rotate @s facing entity @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] eyes
data modify entity @s angry_at set from entity @e[type=minecraft:player,tag=daisukes.zt_me,limit=1] UUID
execute store result entity @s anger_end_time long 1 run scoreboard players get #anger_end daisukes.zt
function daisukes:modifiers/zombie_tsunami/horde/traits_piglin with storage daisukes:zombie_tsunami cfg
particle minecraft:poof ~ ~0.9 ~ 0.35 0.6 0.35 0.02 16
