# As a player without the pumpkin, where they are. A helper item_display (sp_tmp) makes a new pumpkin with what they
# wear on the head inside (empty if nothing), the pumpkin goes on the head and the helper disappears. If the helper
# couldn't be created, nothing would change: it tries again next tick
summon minecraft:item_display ~ ~ ~ {Tags: ["daisukes.sp_tmp"], item: {id: "minecraft:carved_pumpkin", count: 1, components: {"minecraft:enchantments": {"minecraft:binding_curse": 1}, "minecraft:max_stack_size": 1, "minecraft:custom_data": {daisukes_pumpkin: {}}}}}
data modify entity @n[type=minecraft:item_display,tag=daisukes.sp_tmp] item.components."minecraft:custom_data".daisukes_pumpkin.helmet set from entity @s equipment.head
item replace entity @s armor.head from entity @n[type=minecraft:item_display,tag=daisukes.sp_tmp] contents
kill @n[type=minecraft:item_display,tag=daisukes.sp_tmp]
