# Containers break too, but their contents (and the container) drop
execute if block ~ ~ ~ #daisukes:heavy_container run return run function daisukes:modifiers/heavy/spill

execute unless block ~ ~ ~ #daisukes:heavy_empty unless block ~ ~ ~ #daisukes:heavy_unbreakable run setblock ~ ~ ~ air destroy
