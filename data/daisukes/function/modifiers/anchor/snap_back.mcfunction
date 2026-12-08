# Above the anchor, where they float; if they don't fit there (low ceiling), on the ground next to the anchor (float
# will lift them as far as it can)
execute at @e[type=minecraft:marker,tag=daisukes.anchor_root,limit=1] positioned ~ ~3.2 ~ if function daisukes:modifiers/anchor/space run tp @s ~ ~ ~
execute at @e[type=minecraft:marker,tag=daisukes.anchor_root,limit=1] positioned ~ ~3.2 ~ unless function daisukes:modifiers/anchor/space at @e[type=minecraft:marker,tag=daisukes.anchor_root,limit=1] run tp @s ~ ~ ~
execute store result score #last daisukes.anchor run data get entity @s Pos[1] 1000
execute at @s run playsound minecraft:block.chain.hit player @a ~ ~ ~ 1 0.7
