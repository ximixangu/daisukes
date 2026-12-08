# Every second while Outer Space is not active: mobs in chunks that weren't loaded and players who were offline (they'd
# keep low gravity forever)
execute if data storage daisukes:state {active: ["moon"]} run return 0
execute as @e[tag=daisukes.moon] run function daisukes:modifiers/moon/restore
