# Macro: {p}, the pitch. As a player, where it must sound: a groan of the horde coming for them (daisukes.zt_v,
# wave/aim). Zombie, drowned, husk or angry zombified piglin. Up to 40 blocks
$execute if score @s daisukes.zt_v matches 1 run playsound minecraft:entity.zombie.ambient hostile @a ~ ~ ~ 2.5 $(p)
$execute if score @s daisukes.zt_v matches 2 run playsound minecraft:entity.drowned.ambient_water hostile @a ~ ~ ~ 2.5 $(p)
$execute if score @s daisukes.zt_v matches 3 run playsound minecraft:entity.husk.ambient hostile @a ~ ~ ~ 2.5 $(p)
$execute if score @s daisukes.zt_v matches 4 run playsound minecraft:entity.zombified_piglin.angry hostile @a ~ ~ ~ 2.5 $(p)
