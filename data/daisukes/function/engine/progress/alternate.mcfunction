# Alternating phases (engine/next, after each roll): the next roll uses the other number (2, 1, 2, 1... or 3, 2, 3, 2...)
scoreboard players add #alternate daisukes.engine 1
execute if score #alternate daisukes.engine matches 2.. run scoreboard players set #alternate daisukes.engine 0
