# Macro: {i}. Treu la posicio i de la llista i fa sortir aquella ranura: la segona ma (-106) o container.<Slot>
$data modify storage daisukes:item_drop r.slot set from storage daisukes:item_drop inv[$(i)].Slot
$data remove storage daisukes:item_drop inv[$(i)]
execute if data storage daisukes:item_drop r{slot: -106b} run return run function daisukes:modifiers/item_drop/scatter/throw {s: "weapon.offhand"}
function daisukes:modifiers/item_drop/scatter/container with storage daisukes:item_drop r
