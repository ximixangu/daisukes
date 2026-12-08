# Macro {slot}. As the holder, next to the helper: the item moves to the helper, loses its item_model (back to its own,
# and its contents' if it's a bundle) and returns to its slot
$item replace entity @n[type=minecraft:item_display,tag=daisukes.cb_tmp] contents from entity @s $(slot)
data remove entity @n[type=minecraft:item_display,tag=daisukes.cb_tmp] item.components."minecraft:item_model"
data remove entity @n[type=minecraft:item_display,tag=daisukes.cb_tmp] item.components."minecraft:bundle_contents"[{components: {"minecraft:item_model": "minecraft:structure_void"}}].components."minecraft:item_model"
$item replace entity @s $(slot) from entity @n[type=minecraft:item_display,tag=daisukes.cb_tmp] contents
