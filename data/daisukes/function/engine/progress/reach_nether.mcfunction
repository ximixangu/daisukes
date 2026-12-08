# First player in the Nether. Several players may call it in the same tick: only the first counts
execute if score #nether_reached daisukes.engine matches 1 run return 0
scoreboard players set #nether_reached daisukes.engine 1

tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {selector: "@s", color: "gold"}, {text: " has entered the Nether!", color: "red"}]
