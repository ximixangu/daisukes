# First piglin trade of the game (advancement daisukes:progress/piglin_trade: an adult piglin takes a gold ingot,
# thrown or given, as in Oh Shiny). With a blaze rod: phase 3.
# Several players may call it in the same tick: only the first counts
execute if score #piglin_reached daisukes.engine matches 1 run return 0
scoreboard players set #piglin_reached daisukes.engine 1

tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {selector: "@s", color: "gold"}, {text: " bartered with a piglin!", color: "gold"}]
