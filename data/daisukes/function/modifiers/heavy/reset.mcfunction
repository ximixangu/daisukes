# The reference height becomes the current one
scoreboard players operation @s daisukes.weight = #y daisukes.weight
scoreboard players set @s daisukes.weight_fall 0

# If they just respawned, the chain of hits restarts too
execute if score @s daisukes.weight_dead matches 1.. run scoreboard players set @s daisukes.weight_hits 0
scoreboard players set @s daisukes.weight_dead 0
