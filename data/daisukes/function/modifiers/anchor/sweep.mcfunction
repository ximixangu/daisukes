# Every second
scoreboard players set #sweep daisukes.anchor 0
# Leftovers of old anchorings (they were in unloaded chunks) and chained players coming back (they were offline)
execute as @e[tag=daisukes.anchor,type=!minecraft:player] unless score @s daisukes.anchor = #event daisukes.anchor run function daisukes:modifiers/anchor/remove
execute as @a[tag=daisukes.anchor_p] unless score @s daisukes.anchor = #event daisukes.anchor run function daisukes:modifiers/anchor/restore
execute if score #phase daisukes.anchor matches 3 run bossbar set daisukes:anchor players @a
# Items still glowing from before (ender chest, frames, armor stands, allays, or back from a container)
execute as @a run function daisukes:modifiers/anchor/sweep_player with storage daisukes:anchor m
execute as @e[type=#daisukes:anchor/holders] run function daisukes:modifiers/anchor/sweep_holder
