scoreboard players add #t daisukes.anchor 1
# Disconnected, dead, creative or spectator: freed. And if all else fails, 60 s at most
execute unless entity @e[type=minecraft:player,tag=daisukes.anchor_p,gamemode=!creative,gamemode=!spectator] run return run function daisukes:modifiers/anchor/free
execute if score #t daisukes.anchor matches 1200.. run return run function daisukes:modifiers/anchor/free
execute as @e[type=minecraft:player,tag=daisukes.anchor_p,gamemode=!creative,gamemode=!spectator] at @s run function daisukes:modifiers/anchor/float
function daisukes:modifiers/anchor/chain_draw
execute if score #pulse daisukes.anchor matches 0.. at @e[type=minecraft:marker,tag=daisukes.anchor_root,limit=1] positioned ^ ^2.5625 ^ facing entity @a[tag=daisukes.anchor_p,limit=1] feet run function daisukes:modifiers/anchor/pulse

# The glowing item: everyone has one at all times (keep). Whoever has nothing to mark tries again every 10 ticks
scoreboard players operation #t10 daisukes.anchor = #t daisukes.anchor
scoreboard players operation #t10 daisukes.anchor %= #10 daisukes.anchor
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/anchor/keep with storage daisukes:anchor m
# If the chained player has nothing that can glow (empty inventory...), the chain rusts: 1 link every 3 s
execute if entity @a[tag=daisukes.anchor_p,tag=daisukes.anchor_m] run scoreboard players set #rust daisukes.anchor 0
execute unless entity @a[tag=daisukes.anchor_p,tag=daisukes.anchor_m] run scoreboard players add #rust daisukes.anchor 1
execute if score #rust daisukes.anchor matches 60.. run function daisukes:modifiers/anchor/rust

# Ambient: soul sparks at the base, glyphs on the rings and a glow at the eye
scoreboard players operation #t5 daisukes.anchor = #t daisukes.anchor
scoreboard players operation #t5 daisukes.anchor %= #5 daisukes.anchor
execute if score #t5 daisukes.anchor matches 0 at @e[type=minecraft:marker,tag=daisukes.anchor_root,limit=1] run function daisukes:modifiers/anchor/ambient
