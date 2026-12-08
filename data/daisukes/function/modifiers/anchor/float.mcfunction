# As the chained player. They float like a tied balloon: gravity (attribute) is computed every tick so they head to
# 3.2 blocks above the anchor, with a gentle sway (+-0.4 blocks every 6 s). No slowness or speed (zoom)
#  g = 0.002 x (height - target) + 0.05 x velocity, between -0.025 and 0.025 (normal is 0.08). All in millionths
execute store result score #y daisukes.anchor run data get entity @s Pos[1] 1000
# Sway: a circle (s, c between -1000 and 1000) turning 52/1000 every tick, stable with integers
scoreboard players operation #ds daisukes.anchor = #c daisukes.anchor
scoreboard players operation #ds daisukes.anchor *= #52 daisukes.anchor
scoreboard players operation #ds daisukes.anchor /= #1000 daisukes.anchor
scoreboard players operation #s daisukes.anchor += #ds daisukes.anchor
scoreboard players operation #dc daisukes.anchor = #s daisukes.anchor
scoreboard players operation #dc daisukes.anchor *= #52 daisukes.anchor
scoreboard players operation #dc daisukes.anchor /= #1000 daisukes.anchor
scoreboard players operation #c daisukes.anchor -= #dc daisukes.anchor
scoreboard players operation #goal daisukes.anchor = #s daisukes.anchor
scoreboard players operation #goal daisukes.anchor *= #2 daisukes.anchor
scoreboard players operation #goal daisukes.anchor /= #5 daisukes.anchor
scoreboard players operation #goal daisukes.anchor += #ry daisukes.anchor
scoreboard players add #goal daisukes.anchor 3200
scoreboard players operation #g daisukes.anchor = #y daisukes.anchor
scoreboard players operation #g daisukes.anchor -= #goal daisukes.anchor
scoreboard players operation #g daisukes.anchor *= #2 daisukes.anchor
scoreboard players operation #v daisukes.anchor = #y daisukes.anchor
scoreboard players operation #v daisukes.anchor -= #last daisukes.anchor
scoreboard players operation #v daisukes.anchor *= #50 daisukes.anchor
scoreboard players operation #g daisukes.anchor += #v daisukes.anchor
scoreboard players operation #last daisukes.anchor = #y daisukes.anchor
execute if score #g daisukes.anchor matches 25001.. run scoreboard players set #g daisukes.anchor 25000
execute if score #g daisukes.anchor matches ..-25001 run scoreboard players set #g daisukes.anchor -25000
# add_value modifier = g - 0.08
scoreboard players remove #g daisukes.anchor 80000
execute store result storage daisukes:anchor g.grav double 0.000001 run scoreboard players get #g daisukes.anchor
attribute @s minecraft:gravity modifier remove daisukes:anchor
function daisukes:modifiers/anchor/gravity with storage daisukes:anchor g
# 7-block rope: further away, it pulls them toward the anchor
execute unless entity @e[type=minecraft:marker,tag=daisukes.anchor_root,distance=..7] run function daisukes:modifiers/anchor/pull
