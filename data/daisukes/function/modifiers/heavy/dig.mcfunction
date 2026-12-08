# A protected block stops the sinking: the bottom is right above it
execute if block ~ ~ ~ #daisukes:heavy_unbreakable positioned ~ ~1 ~ run return run function daisukes:modifiers/heavy/bottom

function daisukes:modifiers/heavy/break
scoreboard players remove #d daisukes.weight 100
execute if score #d daisukes.weight matches 100.. positioned ~ ~-1 ~ run return run function daisukes:modifiers/heavy/dig

# Last block: the bottom, where you'll end up
function daisukes:modifiers/heavy/bottom
