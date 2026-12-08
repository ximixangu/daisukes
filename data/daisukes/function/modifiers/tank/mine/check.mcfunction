# As a mine, where it is, 4 times per second. No id (from an earlier activation: it was in an unloaded chunk when it
# ended): removed. Lit: counted in #lit (if it was in an unloaded chunk, it explodes now). Otherwise, if it lost the
# ground below (mined, an explosion...), it breaks without exploding, like a pressure plate
execute unless score @s daisukes.tk_id matches 1.. run return run kill @s
execute if entity @s[tag=daisukes.tk_lit] run return run scoreboard players add #lit daisukes.tk 1
execute if block ~ ~-0.05 ~ #daisukes:tank/loose run function daisukes:modifiers/tank/mine/pop
