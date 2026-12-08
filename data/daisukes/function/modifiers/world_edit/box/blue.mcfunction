# As the chosen candidate, at its origin: the blue box of pair #next (it carries the dimension)
function daisukes:modifiers/world_edit/box/new
tag @s add daisukes.we_blue
data modify entity @s data.dim set from storage daisukes:world_edit dim
function daisukes:modifiers/world_edit/box/edges with storage daisukes:world_edit config.blue
