# Every second (core/leftovers) while Snake is not active: segments left behind (those shrinking at the end and those in
# unloaded chunks) and the tags of players who were offline
execute if data storage daisukes:state {active: ["snake"]} run return 0
kill @e[type=minecraft:block_display,tag=daisukes.sn]
tag @a remove daisukes.sn_on
tag @a remove daisukes.sn_me
