# src's look: model, name and glint. src goes into the buffer so its type can be read
data modify entity @e[type=item_display,tag=daisukes.shift_buf,limit=1] item set from storage daisukes:shift src
data modify storage daisukes:shift look set value {g:0b}
data modify storage daisukes:shift look.m set from storage daisukes:shift src.id
data modify storage daisukes:shift look.m set from storage daisukes:shift src.components."minecraft:item_model"
# Glints if enchanted, if it's a lodestone compass or if the item itself says so
execute if items entity @e[type=item_display,tag=daisukes.shift_buf,limit=1] contents *[enchantments~[{}]] run data modify storage daisukes:shift look.g set value 1b
execute if items entity @e[type=item_display,tag=daisukes.shift_buf,limit=1] contents minecraft:compass[lodestone_tracker] run data modify storage daisukes:shift look.g set value 1b
execute if items entity @e[type=item_display,tag=daisukes.shift_buf,limit=1] contents *[enchantment_glint_override=true] run data modify storage daisukes:shift look.g set value 1b
execute if items entity @e[type=item_display,tag=daisukes.shift_buf,limit=1] contents *[enchantment_glint_override=false] run data modify storage daisukes:shift look.g set value 0b
function daisukes:modifiers/hotbar_shift/name
