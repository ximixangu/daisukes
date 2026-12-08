scoreboard objectives add daisukes.bone_voyage dummy
scoreboard objectives add daisukes.bone_voyage_add dummy

# Settings (can be changed here):
#   #interval -> how much each player builds up before trying to spawn a skeleton.
#                Each tick adds 1..3 (2 on average): 100 = about 50 ticks (~2.5 s).
#   #max      -> max skeletons of this modifier within 48 blocks of a player.
scoreboard players set #interval daisukes.bone_voyage 400
scoreboard players set #max daisukes.bone_voyage 4

function daisukes:util/in_worlds {cmd: "weather thunder"}
function daisukes:util/in_worlds {cmd: "gamerule advance_weather false"}
