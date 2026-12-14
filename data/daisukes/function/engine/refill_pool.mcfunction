# Fills the pool with every registered modifier, as [{id: "flooded"}, {id: "alyra"}, ...]
# (compounds allow removing by name: pool[{id: "flooded"}])
scoreboard players set #refilled daisukes.math 1

data modify storage daisukes:temp pool set value []

data remove storage daisukes:temp refill_queue
data modify storage daisukes:temp refill_queue set from storage daisukes:registry modifiers

execute if data storage daisukes:temp refill_queue[0] run function daisukes:engine/refill_pool_loop
