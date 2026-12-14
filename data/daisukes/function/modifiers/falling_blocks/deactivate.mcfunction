kill @e[type=minecraft:marker,tag=daisukes.falling_look]
kill @e[type=minecraft:marker,tag=daisukes.falling_cand]
scoreboard objectives remove daisukes.falling
advancement revoke @a only daisukes:falling_blocks/place
advancement revoke @a only daisukes:falling_blocks/where
advancement revoke @a only daisukes:falling_blocks/used
tag @a remove daisukes.falling_placing
tag @a remove daisukes.falling_many
tag @a remove daisukes.falling_who
data remove storage daisukes:falling main
data remove storage daisukes:falling off
data remove storage daisukes:falling state
data remove storage daisukes:falling w
