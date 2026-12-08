# L'horda es marceix (clear) i torna el bon temps. Fora els objectius i la configuracio
function daisukes:modifiers/zombie_tsunami/clear

function daisukes:util/in_worlds {cmd: "weather clear"}
function daisukes:util/in_worlds {cmd: "gamerule advance_weather true"}

scoreboard objectives remove daisukes.zt
scoreboard objectives remove daisukes.zt_n
scoreboard objectives remove daisukes.zt_dir
scoreboard objectives remove daisukes.zt_v
scoreboard objectives remove daisukes.zt_g
data remove storage daisukes:zombie_tsunami ready
data remove storage daisukes:zombie_tsunami cfg
data remove storage daisukes:zombie_tsunami arg
