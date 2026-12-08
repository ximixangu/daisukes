# Stronghold found (advancement daisukes:progress/stronghold, as Eye Spy): phase 5.
# Several players may call it in the same tick: only the first counts
execute if score #stronghold_reached daisukes.engine matches 1 run return 0
scoreboard players set #stronghold_reached daisukes.engine 1

tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {selector: "@s", color: "gold"}, {text: " found the stronghold!", color: "gold"}]
