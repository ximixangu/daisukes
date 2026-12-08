# One modifier of daisukes:temp queue per call (engine/tick_execute)
data modify storage daisukes:temp macro_exec.active set from storage daisukes:temp queue[0]

function daisukes:engine/tick_active with storage daisukes:temp macro_exec

data remove storage daisukes:temp queue[0]

execute if data storage daisukes:temp queue[0] run function daisukes:engine/tick_active_loop
