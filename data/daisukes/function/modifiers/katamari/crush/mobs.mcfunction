# Macro {w2, d, dy}. As a player, at their feet: the mobs they touch
tag @s add daisukes.km_me
$execute positioned ~-$(w2) ~ ~-$(w2) as @e[type=#daisukes:katamari/crushable,dx=$(d),dy=$(dy),dz=$(d)] run function daisukes:modifiers/katamari/crush/mob
tag @s remove daisukes.km_me
