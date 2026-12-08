# Every second while Jump King is not active: whoever still has leftovers (wasn't there when it was deactivated, or was
# in the air) loses them
execute if data storage daisukes:state {active: ["jump_king"]} run return 0
execute as @a[tag=daisukes.jk_ok] run function daisukes:modifiers/jump_king/clean
execute as @a[tag=daisukes.jk_off] run function daisukes:modifiers/jump_king/clean
execute as @a[tag=daisukes.jk_fall] run function daisukes:modifiers/jump_king/clean
