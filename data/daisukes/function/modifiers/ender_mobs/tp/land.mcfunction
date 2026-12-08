# As the mob, at the landing spot (block center; the mob is still where it was). Like an enderman: the sound at both
# ends and sparkles from one to the other (the start ones from util/teleport; the arrival ones from Heisenberg)
scoreboard players set #done daisukes.em 1
execute at @s run particle minecraft:portal ~ ~1 ~ 0.5 0.5 0.5 0.1 30
execute at @s run playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 1
scoreboard players set #steps daisukes.em 0
execute facing entity @s feet run function daisukes:modifiers/ender_mobs/tp/trail
# If it was riding (a boat, a spider...), it gets off. It arrives facing its target, if one is near
ride @s dismount
execute if score #guard daisukes.em matches 1.. run tp @s ~ ~ ~ facing entity @n[tag=daisukes.em_tgt] eyes
execute if score #guard daisukes.em matches 0 run tp @s ~ ~ ~
particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.5 0.3 0.05 15
playsound minecraft:entity.enderman.teleport hostile @a ~ ~ ~ 1 1
return 1
