# No wall at feet height: the ground next to it sinks (the surface)
execute if block ~ ~ ~ #daisukes:heavy_empty run return run execute positioned ~ ~-1 ~ run function daisukes:modifiers/heavy/break

# With a wall (or a step): the two lower blocks break, so you can get through
function daisukes:modifiers/heavy/break
execute positioned ~ ~1 ~ run function daisukes:modifiers/heavy/break
