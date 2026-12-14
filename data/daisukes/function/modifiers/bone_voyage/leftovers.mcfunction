# Every second while Bone Voyage is not active: skeletons left in unloaded chunks (no slimes from Slimey's Oozing)
execute if data storage daisukes:state {active: ["bone_voyage"]} run return 0
effect clear @e[type=minecraft:skeleton,tag=daisukes.voyage_skeleton] minecraft:oozing
kill @e[type=minecraft:skeleton,tag=daisukes.voyage_skeleton]
