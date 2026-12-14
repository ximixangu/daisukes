function daisukes:util/in_worlds {cmd: "weather clear"}
function daisukes:util/in_worlds {cmd: "gamerule advance_weather true"}

# The modifier's skeletons go (no slimes from Slimey's Oozing)
effect clear @e[type=minecraft:skeleton,tag=daisukes.voyage_skeleton] minecraft:oozing
kill @e[type=minecraft:skeleton,tag=daisukes.voyage_skeleton]

scoreboard objectives remove daisukes.bone_voyage
scoreboard objectives remove daisukes.bone_voyage_add
