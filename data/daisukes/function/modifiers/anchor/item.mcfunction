# As each new item on the ground (only once). If it carries the mark, it's removed; if it's from the current
# anchoring, it returns to whoever dropped it and, while the chained player waits, breaks links
tag @s add daisukes.anchor_seen
execute unless items entity @s contents *[minecraft:custom_data~{daisukes_anchor:{}}] run return 0
scoreboard players set #nn daisukes.anchor 0
execute store result score #nn daisukes.anchor run data get entity @s Item.components."minecraft:custom_data".daisukes_anchor.n
execute if score #nn daisukes.anchor = #event daisukes.anchor unless score #event daisukes.anchor matches 0 run function daisukes:modifiers/anchor/gift
item modify entity @s contents daisukes:anchor/unmark
