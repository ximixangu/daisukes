# El jardi es marceix (clear) i fora els scoreboards i la configuracio
function daisukes:modifiers/power_plants/clear
scoreboard objectives remove daisukes.plant
scoreboard objectives remove daisukes.plant_n
scoreboard objectives remove daisukes.plant_s
scoreboard objectives remove daisukes.plant_g
scoreboard objectives remove daisukes.plant_a
scoreboard objectives remove daisukes.plant_t
data remove storage daisukes:power_plants ready
data remove storage daisukes:power_plants cfg
data remove storage daisukes:power_plants arg
data remove storage daisukes:power_plants fling
