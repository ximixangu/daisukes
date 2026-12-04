# Dos fantasmes a sobre seu (o al seu costat, si no hi ha lloc), que no es cremen de dia durant 60 s
playsound minecraft:entity.phantom.swoop hostile @a ~ ~ ~ 1 1
execute if block ~ ~3 ~ #minecraft:air if block ~ ~4 ~ #minecraft:air positioned ~ ~3 ~ run return run function daisukes:modifiers/trivia/punish/phantoms_here
execute positioned ~ ~1 ~ run function daisukes:modifiers/trivia/punish/phantoms_here
