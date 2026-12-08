# Every second. Segments of whoever is gone (disconnected) or from an earlier activation (no id: they were in an unloaded
# chunk) disappear. Meanwhile each tail goes back to its length (if far segments got loaded again)
tag @e[type=minecraft:block_display,tag=daisukes.sn_seg] add daisukes.sn_orphan
execute as @a[tag=daisukes.sn_on] run function daisukes:modifiers/snake/claim
execute as @e[type=minecraft:block_display,tag=daisukes.sn_orphan] run function daisukes:modifiers/snake/seg/retire
