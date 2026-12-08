# Macro {id: "modifier"}: removes the modifier from the pool and the candidates, and everything incompatible with it
# from the candidates
$data remove storage daisukes:temp pool[{id: "$(id)"}]
$data remove storage daisukes:temp candidates[{id: "$(id)"}]

data remove storage daisukes:temp block_queue
$data modify storage daisukes:temp block_queue set from storage daisukes:registry conflicts.$(id)

execute if data storage daisukes:temp block_queue[0] run function daisukes:engine/incompat/block_loop
