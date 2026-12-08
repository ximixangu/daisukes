# Every second (core/leftovers), only while Clockwork is not active: keys in unloaded chunks, or players who were away
execute if data storage daisukes:state {active: ["clockwork"]} run return 0
execute as @e[type=minecraft:item_display,tag=daisukes.cw] run function daisukes:modifiers/clockwork/remove
execute as @a[tag=daisukes.cw_has] run function daisukes:modifiers/clockwork/clear
execute as @a[tag=daisukes.cw_frozen] run function daisukes:modifiers/clockwork/unfreeze
