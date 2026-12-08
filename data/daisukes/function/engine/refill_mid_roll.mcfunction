# The pool ran out of compatible candidates mid-roll: refill it, then drop the ones already picked in this roll and
# everything incompatible with them
function daisukes:engine/refill_pool

data remove storage daisukes:temp candidates
data modify storage daisukes:temp candidates set from storage daisukes:temp pool

data remove storage daisukes:temp reapply_queue
data modify storage daisukes:temp reapply_queue set from storage daisukes:state active

execute if data storage daisukes:temp reapply_queue[0] run function daisukes:engine/refill_mid_roll_loop
