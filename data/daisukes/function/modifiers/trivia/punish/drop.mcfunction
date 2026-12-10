# What they hold in each hand flies away from them (up to some 10 blocks), and nobody can pick it up for 3 s. With
# nothing to throw (empty hands, or another modifier's items): weakness instead
scoreboard players set #thrown daisukes.trivia 0
function daisukes:modifiers/trivia/punish/throw {s: "weapon.mainhand", v: 550}
function daisukes:modifiers/trivia/punish/throw {s: "weapon.offhand", v: 550}
execute if score #thrown daisukes.trivia matches 0 run function daisukes:modifiers/trivia/punish/weakness
