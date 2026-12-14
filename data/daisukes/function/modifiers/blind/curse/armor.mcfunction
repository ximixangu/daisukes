# As a player: the armor they wear (it looks the same on the body; only the icon changes)
execute if items entity @s armor.head *[minecraft:item_model,!minecraft:item_model="minecraft:structure_void",!minecraft:item_model="minecraft:air"] run item modify entity @s armor.head daisukes:blind/curse
execute if items entity @s armor.chest *[minecraft:item_model,!minecraft:item_model="minecraft:structure_void",!minecraft:item_model="minecraft:air"] run item modify entity @s armor.chest daisukes:blind/curse
execute if items entity @s armor.legs *[minecraft:item_model,!minecraft:item_model="minecraft:structure_void",!minecraft:item_model="minecraft:air"] run item modify entity @s armor.legs daisukes:blind/curse
execute if items entity @s armor.feet *[minecraft:item_model,!minecraft:item_model="minecraft:structure_void",!minecraft:item_model="minecraft:air"] run item modify entity @s armor.feet daisukes:blind/curse
