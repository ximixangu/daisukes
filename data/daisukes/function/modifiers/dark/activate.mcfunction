# Counter of consecutive ticks in the dark for each player
scoreboard objectives add daisukes.dark dummy

# Night falls and time stops while the modifier lasts
function daisukes:util/in_worlds {cmd: "time set minecraft:midnight"}
function daisukes:util/in_worlds {cmd: "gamerule advance_time false"}
