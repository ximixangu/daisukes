# As each player, at their feet. With something in hand, counts how long they've held the same thing (hold); empty hand,
# zero. now: the selected slot and the item (no count or components: using it up or using it doesn't count)
execute unless items entity @s weapon.mainhand * run return run scoreboard players set @s daisukes.slippery 0
execute unless score @s daisukes.slippery_u = @s daisukes.slippery_u store result score @s daisukes.slippery_u run data get entity @s UUID[0]
execute store result storage daisukes:slippery m.u int 1 run scoreboard players get @s daisukes.slippery_u
execute store result storage daisukes:slippery now.slot int 1 run data get entity @s SelectedItemSlot
data modify storage daisukes:slippery now.id set from entity @s SelectedItem.id
function daisukes:modifiers/slippery/hold with storage daisukes:slippery m
