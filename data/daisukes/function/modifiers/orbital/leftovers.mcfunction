# Every second (core/leftovers), only while Orbital is not active: orbs that were in unloaded chunks and the "first orb"
# tag of whoever was offline
execute if data storage daisukes:state {active: ["orbital"]} run return 0
kill @e[tag=daisukes.orb]
tag @a remove daisukes.orb_rookie
