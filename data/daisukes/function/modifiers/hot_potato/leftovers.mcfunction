# Every second while Hot Potato is not active (core/leftovers): a potato that stayed in an unloaded chunk, and the
# holder's tag of whoever was offline
execute if data storage daisukes:state {active: ["hot_potato"]} run return 0
kill @e[type=item_display,tag=daisukes.hot_potato]
tag @e[tag=daisukes.hot_potato_holder] remove daisukes.hot_potato_holder
