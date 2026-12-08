# Every second while Slimey is not active: whoever still has leftovers (wasn't there when it was deactivated, or was in
# the air) loses them
execute if data storage daisukes:state {active: ["slimey"]} run return 0
execute as @a[tag=daisukes.slimey] run function daisukes:modifiers/slimey/clean
