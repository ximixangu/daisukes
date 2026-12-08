# Every second (core/leftovers), only while Laser Eyes is not active: lasers and marks that were in unloaded chunks when
# it ended (or the world closed with the modifier active), and spectators who were offline
execute if data storage daisukes:state {active: ["laser_eyes"]} run return 0
kill @e[tag=daisukes.le,type=!minecraft:player]
tag @a remove daisukes.le_ghost
tag @a remove daisukes.le_me
