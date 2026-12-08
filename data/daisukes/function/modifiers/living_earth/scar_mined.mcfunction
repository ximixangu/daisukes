# As a black block just broken: drops nothing and becomes a hole again (with the same saved block)
execute positioned ~-0.5 ~-0.5 ~-0.5 run kill @e[type=minecraft:item,dx=0,dy=0,dz=0,nbt={Age: 0s}]
tag @s remove daisukes.earth_set
tag @s add daisukes.earth_wait
scoreboard players reset @s daisukes.earth
scoreboard players set @s daisukes.earth_t 80
data merge entity @s {transformation: {translation: [0f, 0f, 0f], scale: [0f, 0f, 0f]}}
