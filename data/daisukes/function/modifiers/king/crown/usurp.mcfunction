# As the crown of a King who just died: flies to the killer's head, who will be "King" until the interregnum ends (and
# meanwhile has Strength and Speed to finish off the court)
execute as @a[tag=daisukes.king_usurper,limit=1] at @s run function daisukes:modifiers/king/player/usurper with storage daisukes:king arg
tag @s add daisukes.king_fly
tag @s add daisukes.king_to_wearer
scoreboard players set @s daisukes.king_t 0
playsound minecraft:entity.allay.item_thrown master @a[distance=..32] ~ ~ ~ 1 0.8
