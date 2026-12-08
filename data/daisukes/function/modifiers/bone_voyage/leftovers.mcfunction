# Every second while Bone Voyage is not active: skeletons left in unloaded chunks
execute if data storage daisukes:state {active: ["bone_voyage"]} run return 0
kill @e[type=minecraft:skeleton,tag=daisukes.voyage_skeleton]
