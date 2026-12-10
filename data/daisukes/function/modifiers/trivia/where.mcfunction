# As a player, where they are: in #w, the dimension (0 the Overworld or any other, 1 the Nether, 2 the End, 3 and 4
# Fahare's; without Fahare those two lines fail and do nothing)
scoreboard players set #w daisukes.trivia 0
execute if dimension minecraft:the_nether run scoreboard players set #w daisukes.trivia 1
execute if dimension minecraft:the_end run scoreboard players set #w daisukes.trivia 2
execute if dimension fahare:overworld run scoreboard players set #w daisukes.trivia 3
execute if dimension fahare:limbo run scoreboard players set #w daisukes.trivia 4
