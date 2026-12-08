# Every second while Thunderstruck is not active: bolt marks in chunks that weren't loaded
execute if data storage daisukes:state {active: ["thunderstruck"]} run return 0
kill @e[type=minecraft:marker,tag=daisukes.thunder_target]
