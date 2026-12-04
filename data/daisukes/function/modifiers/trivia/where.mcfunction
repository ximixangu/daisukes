# Com al jugador, on es: a #w, la dimensio (0 overworld o qualsevol altra, 1 nether, 2 end, 3 i 4 les de Fahare; sense
# Fahare aquestes dues linies fallen i no fan res)
scoreboard players set #w daisukes.trivia 0
execute if dimension minecraft:the_nether run scoreboard players set #w daisukes.trivia 1
execute if dimension minecraft:the_end run scoreboard players set #w daisukes.trivia 2
execute if dimension fahare:overworld run scoreboard players set #w daisukes.trivia 3
execute if dimension fahare:limbo run scoreboard players set #w daisukes.trivia 4
