# src's max durability: a copy (the buffer's) is left at 0 durability and its damage is read
item modify entity @e[type=item_display,tag=daisukes.shift_buf,limit=1] contents {function:"minecraft:set_damage",damage:0}
data modify storage daisukes:shift x.components."minecraft:max_damage" set from entity @e[type=item_display,tag=daisukes.shift_buf,limit=1] item.components."minecraft:damage"
data modify storage daisukes:shift x.components."minecraft:damage" set from storage daisukes:shift src.components."minecraft:damage"
data modify storage daisukes:shift x.components."minecraft:max_stack_size" set value 1
