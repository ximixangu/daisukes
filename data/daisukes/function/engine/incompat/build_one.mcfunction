# Macro {a: "modifier"}: goes through its incompatible.<a> list (if any)
data remove storage daisukes:temp pair_queue
$data modify storage daisukes:temp pair_queue set from storage daisukes:registry incompatible.$(a)

execute if data storage daisukes:temp pair_queue[0] run function daisukes:engine/incompat/build_pair_loop
