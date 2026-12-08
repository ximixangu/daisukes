# First blaze rod of the game (advancement daisukes:progress/blaze_rod, as Into Fire). With a piglin trade: phase 3.
# Several players may call it in the same tick: only the first counts
execute if score #blaze_reached daisukes.engine matches 1 run return 0
scoreboard players set #blaze_reached daisukes.engine 1

tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {selector: "@s", color: "gold"}, {text: " got the first blaze rod!", color: "gold"}]
