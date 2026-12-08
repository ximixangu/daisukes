# Macro {index}: the randomly picked candidate
$data modify storage daisukes:temp macro_pick.id set from storage daisukes:temp candidates[$(index)].id

# Active in this roll
data modify storage daisukes:state active append from storage daisukes:temp macro_pick.id

data modify storage daisukes:temp macro_key.key set from storage daisukes:temp macro_pick.id
function daisukes:engine/append_text with storage daisukes:temp macro_key

# Out of the pool and the candidates, together with everything incompatible with it
function daisukes:engine/incompat/exclude with storage daisukes:temp macro_pick
