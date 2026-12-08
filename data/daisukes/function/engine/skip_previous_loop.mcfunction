# Removes the previous roll from the candidates (not from the pool), one by one
data modify storage daisukes:temp macro_block.id set from storage daisukes:temp previous[0]
function daisukes:engine/incompat/block_one with storage daisukes:temp macro_block

data remove storage daisukes:temp previous[0]

execute if data storage daisukes:temp previous[0] run function daisukes:engine/skip_previous_loop
