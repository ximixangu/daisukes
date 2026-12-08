# Com a jugador viu (supervivencia o aventura), on es. Compte enrere de la seva onada: quan en queden #warn ticks es
# tria d'on vindra i comencen els gemecs (wave/warn), amb #bang pica la porta (wave/rumble) i a 0 arriba (wave/arrive)
execute unless score @s daisukes.zt matches ..2147483647 run function daisukes:modifiers/zombie_tsunami/wave/start
scoreboard players remove @s daisukes.zt 1
execute if score @s daisukes.zt = #warn daisukes.zt run function daisukes:modifiers/zombie_tsunami/wave/warn
execute if score @s daisukes.zt = #bang daisukes.zt run function daisukes:modifiers/zombie_tsunami/wave/rumble
execute if score @s daisukes.zt matches ..0 run function daisukes:modifiers/zombie_tsunami/wave/arrive
