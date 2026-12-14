# As a garden creeper that just got charged (lightning, Overcharge) or uncharged: its stage sets its radius again
# (charged, rc)
execute if data entity @s {powered: true} run tag @s add daisukes.plant_charged
execute unless data entity @s {powered: true} run tag @s remove daisukes.plant_charged
function daisukes:modifiers/power_plants/grow/stage
