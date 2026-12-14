# Macro {near, far} (storage daisukes:swap arg). As a player with nobody to pair with, at them: a random mob between
# near and far blocks away that stands on the ground or in water, isn't in or over lava and neither rides nor
# carries anything (predicate swap/mob). Never the Ender Dragon or the Wither (bosses that fly and take no effects),
# nor a Power Plants sprout while it's rooted (it has no AI: it would hang in the air where the player was). Two
# players never look for one in the same dimension (match pairs them first), so no mob gets picked twice. If there's
# none, the player stays put this round
$execute as @e[type=!minecraft:player,type=!#daisukes:non_mob,type=!minecraft:ender_dragon,type=!minecraft:wither,tag=!daisukes.plant_root,distance=$(near)..$(far),predicate=daisukes:swap/mob,sort=random,limit=1] run return run scoreboard players operation @s daisukes.swap_pair = #pair daisukes.swap
scoreboard players reset @s daisukes.swap_pair
