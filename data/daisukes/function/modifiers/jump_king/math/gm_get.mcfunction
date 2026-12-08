# As the player: #gm, their game mode (0 survival, 1 adventure, 2 creative)
scoreboard players set #gm daisukes.jk 0
execute if predicate daisukes:jump_king/adventure run scoreboard players set #gm daisukes.jk 1
execute if predicate daisukes:jump_king/creative run scoreboard players set #gm daisukes.jk 2
