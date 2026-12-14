# Every second (core/leftovers), only while Grasping Roots is not active: roots in unloaded chunks and players who were
# offline when it ended
execute if data storage daisukes:state {active: ["roots"]} run return 0
kill @e[tag=daisukes.roots,type=!minecraft:player]
execute as @a[tag=daisukes.roots_tied] run function daisukes:modifiers/roots/unbind
