# Fixes an item saved in an entity's or block's data: the fake one goes, the disguised one back to how it was (and its
# contents, if it's a bundle)
data remove storage daisukes:shift x
$data modify storage daisukes:shift x set from $(src) $(path)
$execute if data storage daisukes:shift x.components."minecraft:custom_data".daisukes_shift.j run return run data remove $(src) $(path)
execute unless data storage daisukes:shift x.components."minecraft:custom_data".daisukes_shift.d unless data storage daisukes:shift x.components."minecraft:bundle_contents"[0] run return 0
function daisukes:modifiers/hotbar_shift/strip
execute if data storage daisukes:shift x.components."minecraft:bundle_contents"[0] run function daisukes:modifiers/hotbar_shift/fix_bundle
$data modify $(src) $(path) set from storage daisukes:shift x
