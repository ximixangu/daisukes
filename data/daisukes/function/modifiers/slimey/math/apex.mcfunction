# Com al jugador que torna d'un rebot: #u, la primera velocitat de baixada (centmilesimes, en positiu) del rebot amb
# que va sortir (slimey_v). Puja, i cada tick v = (v - g) x 0,98, fins que ja no puja
scoreboard players operation #u daisukes.slimey = @s daisukes.slimey_v
scoreboard players set #i daisukes.slimey 0
execute if score #u daisukes.slimey matches 1.. run function daisukes:modifiers/slimey/math/apex_step
scoreboard players operation #u daisukes.slimey *= #-1 daisukes.slimey
