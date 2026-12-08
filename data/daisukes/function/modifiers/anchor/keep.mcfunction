# As each (non-spectator) player while someone is chained. Do they still have their glowing item?
$execute if items entity @s container.* *[minecraft:custom_data~{daisukes_anchor:{n:$(n)}}] run return 0
$execute if items entity @s weapon.offhand *[minecraft:custom_data~{daisukes_anchor:{n:$(n)}}] run return 0
$execute if items entity @s armor.* *[minecraft:custom_data~{daisukes_anchor:{n:$(n)}}] run return 0
$execute if items entity @s player.cursor *[minecraft:custom_data~{daisukes_anchor:{n:$(n)}}] run return 0
$execute if items entity @s player.crafting.* *[minecraft:custom_data~{daisukes_anchor:{n:$(n)}}] run return 0
# No: if they had one and didn't drop it (put it in a chest, ate it, placed it...), another one
execute if entity @s[tag=daisukes.anchor_m] run return run function daisukes:modifiers/anchor/lost
execute if score #t10 daisukes.anchor matches 0 run function daisukes:modifiers/anchor/mark
