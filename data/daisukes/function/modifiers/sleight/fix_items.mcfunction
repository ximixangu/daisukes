# Fixes a list of items (Items) of an entity or a block
$data modify storage daisukes:shift list set from $(src) Items
data modify storage daisukes:shift done set value []
function daisukes:modifiers/sleight/fix_list
$data modify $(src) Items set from storage daisukes:shift done
