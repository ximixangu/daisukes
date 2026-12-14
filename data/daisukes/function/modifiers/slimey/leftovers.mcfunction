# Every second while Slimey is not active: whoever still has leftovers (wasn't there when it was deactivated, or was in
# the air) loses them, and mobs that were in unloaded chunks stop oozing
execute if data storage daisukes:state {active: ["slimey"]} run return 0
execute as @a[tag=daisukes.slimey] run function daisukes:modifiers/slimey/clean
effect clear @e[tag=daisukes.slimey_ooze] minecraft:oozing
tag @e[tag=daisukes.slimey_ooze] remove daisukes.slimey_ooze
