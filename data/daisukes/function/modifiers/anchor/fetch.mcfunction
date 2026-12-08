# As whoever dropped it: the item returns to their hand at once (and only they can pick it up)
data modify entity @e[type=minecraft:item,tag=daisukes.anchor_gift,limit=1] PickupDelay set value 0s
data modify entity @e[type=minecraft:item,tag=daisukes.anchor_gift,limit=1] Owner set from entity @s UUID
tp @e[type=minecraft:item,tag=daisukes.anchor_gift,limit=1] @s
