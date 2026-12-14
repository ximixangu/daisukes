# Macro {i}. Removes position i from the list and drops that slot: the offhand (-106) or container.<Slot>
$data modify storage daisukes:slippery r.slot set from storage daisukes:slippery inv[$(i)].Slot
$data remove storage daisukes:slippery inv[$(i)]
execute if data storage daisukes:slippery r{slot: -106b} run return run function daisukes:modifiers/slippery/scatter/throw {s: "weapon.offhand"}
function daisukes:modifiers/slippery/scatter/container with storage daisukes:slippery r
