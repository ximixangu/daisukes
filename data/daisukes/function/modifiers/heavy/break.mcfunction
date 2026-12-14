# Containers break too, but their contents (and the container) drop
execute if block ~ ~ ~ #daisukes:heavy/container run return run function daisukes:modifiers/heavy/spill

execute unless block ~ ~ ~ #daisukes:heavy/empty unless block ~ ~ ~ #daisukes:heavy/unbreakable run setblock ~ ~ ~ air destroy
