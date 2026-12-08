# Every second (core/leftovers), only while Blind Spot is not active: whatever was in chunks that weren't loaded
execute if data storage daisukes:state {active: ["blind_spot"]} run return 0
kill @e[type=minecraft:marker,tag=daisukes.bspot]
kill @e[type=minecraft:marker,tag=daisukes.bspot_probe]
kill @e[type=minecraft:block_display,tag=daisukes.bspot_pop]
