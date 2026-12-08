# Random junk (loot_table/junk/items) popping out of the ground. Lasts 30 s (Age 5400 of 6000).
# Created as stone and turned into the junk right away (as in item_drop)
summon minecraft:item ~ ~0.1 ~ {Tags: ["daisukes.junk", "daisukes.junk_new"], Age: 5400s, PickupDelay: 10s, Motion: [0.0d, 0.25d, 0.0d], Item: {id: "minecraft:stone", count: 1}}
loot replace entity @n[type=minecraft:item,tag=daisukes.junk_new] contents loot daisukes:junk/items
tag @n[type=minecraft:item,tag=daisukes.junk_new] remove daisukes.junk_new
particle minecraft:poof ~ ~0.3 ~ 0.15 0.1 0.15 0.01 3 normal
