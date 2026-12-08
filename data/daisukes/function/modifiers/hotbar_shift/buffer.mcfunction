# Invisible entity to move items between the inventory and data (created and killed in the same tick)
kill @e[type=item_display,tag=daisukes.shift_buf]
summon item_display ~ ~ ~ {Tags:["daisukes.shift_buf"]}
