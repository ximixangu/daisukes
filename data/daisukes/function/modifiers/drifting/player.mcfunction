# Com a cada jugador viu (no espectador), on es. El primer cop (o si acaba d'entrar), el compte enrere comenca ara
execute unless score @s daisukes.drifting = @s daisukes.drifting run function daisukes:modifiers/drifting/wait
scoreboard players remove @s daisukes.drifting 1
execute if score @s daisukes.drifting matches ..0 run function daisukes:modifiers/drifting/drift
