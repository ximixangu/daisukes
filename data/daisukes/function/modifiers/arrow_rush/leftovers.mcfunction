# Every second (core/leftovers), only while Arrow Rush is not active: click boxes that were in unloaded chunks and the
# tags of whoever was offline
execute if data storage daisukes:state {active: ["arrow_rush"]} run return 0
kill @e[type=minecraft:interaction,tag=daisukes.rush_box]
tag @a remove daisukes.rush_forward
tag @a remove daisukes.rush_left
tag @a remove daisukes.rush_backward
tag @a remove daisukes.rush_right
tag @a remove daisukes.rush_jump
tag @a remove daisukes.rush_sneak
tag @a remove daisukes.rush_clicked
