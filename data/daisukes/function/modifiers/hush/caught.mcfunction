# Three sculk mouths come out of the ground and kill you
tag @s add daisukes.hush_caught
# They come out at feet height; if you're caught in the air (jumping), at block height
execute if entity @s[nbt={OnGround: true}] run function daisukes:modifiers/hush/mouths
execute unless entity @s[nbt={OnGround: true}] align y run function daisukes:modifiers/hush/mouths
particle minecraft:sonic_boom ~ ~1 ~
particle minecraft:sculk_soul ~ ~1 ~ 0.4 0.6 0.4 0.05 20
playsound minecraft:entity.warden.sonic_boom master @a ~ ~ ~ 1.5 1
damage @s 100 minecraft:sonic_boom
