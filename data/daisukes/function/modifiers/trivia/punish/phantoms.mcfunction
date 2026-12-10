# Four phantoms right above them (next to them if there's no room), safe from the sun for 2 minutes
playsound minecraft:entity.phantom.swoop hostile @a ~ ~ ~ 1 1
execute if block ~ ~3 ~ #minecraft:air if block ~ ~4 ~ #minecraft:air positioned ~ ~3 ~ run return run function daisukes:modifiers/trivia/punish/phantoms_here
execute positioned ~ ~1 ~ run function daisukes:modifiers/trivia/punish/phantoms_here
