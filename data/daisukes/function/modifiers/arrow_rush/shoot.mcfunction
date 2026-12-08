# A named marker is the shooter: the death message says "was shot by Arrow Rush".
# It goes behind you so a raised shield can't stop it
execute rotated ~ 0 positioned ^ ^1 ^-1.5 run summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.rush_bow"], CustomName: "Arrow Rush"}
$damage @s $(dmg) minecraft:arrow by @e[type=minecraft:marker,tag=daisukes.rush_bow,limit=1]
kill @e[type=minecraft:marker,tag=daisukes.rush_bow]
# Volley: bows firing and arrows (critical hits) coming from everywhere
playsound minecraft:entity.arrow.shoot player @a[distance=..16] ~ ~ ~ 1 0.9
playsound minecraft:entity.arrow.shoot player @a[distance=..16] ~ ~ ~ 1 1.1
playsound minecraft:entity.arrow.hit player @a[distance=..16] ~ ~ ~ 1 1
particle minecraft:crit ~2.5 ~1.4 ~0 -1 -0.1 0 2 0
particle minecraft:crit ~-2.5 ~1.4 ~0 1 -0.1 0 2 0
particle minecraft:crit ~0 ~1.4 ~2.5 0 -0.1 -1 2 0
particle minecraft:crit ~0 ~1.4 ~-2.5 0 -0.1 1 2 0
particle minecraft:crit ~1.8 ~1.4 ~1.8 -0.7 -0.1 -0.7 2 0
particle minecraft:crit ~-1.8 ~1.4 ~-1.8 0.7 -0.1 0.7 2 0
particle minecraft:crit ~1.8 ~1.4 ~-1.8 -0.7 -0.1 0.7 2 0
particle minecraft:crit ~-1.8 ~1.4 ~1.8 0.7 -0.1 -0.7 2 0
