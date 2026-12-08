# The lasers go out and nothing is left: no lasers, marks, tags or scores (mobs' ones too).
# Fires they started are left alone: they burn and go out like any other fire
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run playsound minecraft:block.beacon.deactivate master @a ~ ~ ~ 0.6 1.6
kill @e[tag=daisukes.le,type=!minecraft:player]
tag @a remove daisukes.le_me
tag @a remove daisukes.le_ghost
scoreboard objectives remove daisukes.le
scoreboard objectives remove daisukes.le_id
scoreboard objectives remove daisukes.le_tgt
scoreboard objectives remove daisukes.le_heat
scoreboard objectives remove daisukes.le_len
data remove storage daisukes:laser_eyes m
