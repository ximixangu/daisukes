# Runs once, 30 s after the modifier ends (scheduled by deactivate)
execute unless data storage daisukes:state {active: ["hot_potato"]} run kill @e[type=item_display,tag=daisukes.potato2]
execute unless data storage daisukes:state {active: ["hot_potato"]} run tag @e[tag=daisukes.potato2_holder] remove daisukes.potato2_holder
