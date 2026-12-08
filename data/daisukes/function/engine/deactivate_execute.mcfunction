# Deactivates every modifier in daisukes:state active (engine/next, engine/clear, debug/set_active_modifier)
data remove storage daisukes:temp queue
data modify storage daisukes:temp queue set from storage daisukes:state active

execute if data storage daisukes:temp queue[0] run function daisukes:engine/deactivate_active_loop
