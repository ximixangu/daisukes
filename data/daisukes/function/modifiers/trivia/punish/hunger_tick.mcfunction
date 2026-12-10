# As a starving player: one tick less and, every second, one more second of Hunger XL while they have more than 6
# points of food and saturation together. Otherwise (or after 60 s at the most) it's over
scoreboard players remove @s daisukes.trivia_hunger 1
scoreboard players operation #m daisukes.trivia = @s daisukes.trivia_hunger
scoreboard players operation #m daisukes.trivia %= #20 daisukes.trivia
execute if score #m daisukes.trivia matches 1.. run return 0
function daisukes:modifiers/trivia/punish/hunger_left
execute if score #n daisukes.trivia matches 7.. if score @s daisukes.trivia_hunger matches 1.. run return run effect give @s minecraft:hunger 1 39
scoreboard players reset @s daisukes.trivia_hunger
