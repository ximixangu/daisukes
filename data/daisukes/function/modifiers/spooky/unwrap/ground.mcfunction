# As a pumpkin on the ground (dropped on death; in creative it can also be thrown): turns into what it kept, right here,
# as the helmet would have dropped. If it kept nothing, it disappears
execute unless data entity @s Item.components."minecraft:custom_data".daisukes_pumpkin.helmet run return run kill @s
data modify entity @s Item set from entity @s Item.components."minecraft:custom_data".daisukes_pumpkin.helmet
