# As the pulse, at the lightning rod block: an arc from where it touched the ground to the tip, and it stays there (the
# discharge goes there, harmless)
scoreboard players set #rod daisukes.oc 1
tag @s add daisukes.oc_grounded
execute align xyz positioned ~0.5 ~1 ~0.5 run tp @e[type=minecraft:marker,tag=daisukes.oc_pointer,limit=1] ~ ~ ~
scoreboard players set #mode daisukes.oc 3
scoreboard players set #steps daisukes.oc 0
scoreboard players set #max daisukes.oc 16
execute at @s positioned ~ ~0.2 ~ facing entity @e[type=minecraft:marker,tag=daisukes.oc_pointer,limit=1] feet run function daisukes:modifiers/overcharge/beam/step
execute align xyz positioned ~0.5 ~1 ~0.5 run tp @s ~ ~ ~
playsound minecraft:block.copper_bulb.turn_on hostile @a ~ ~ ~ 0.8 2
