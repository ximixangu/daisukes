# Markers, souls and mob tags go (mobs still around will be tagged again if it comes up again)
kill @e[type=minecraft:marker,tag=daisukes.soul_marker]
kill @e[type=minecraft:interaction,tag=daisukes.soul]
tag @e[tag=daisukes.soul_host] remove daisukes.soul_host
tag @a remove daisukes.soul_killer
# Leftovers from the old version
kill @e[type=minecraft:marker,tag=daisukes.creeper_marker]
tag @e[tag=daisukes.creeper_host] remove daisukes.creeper_host
