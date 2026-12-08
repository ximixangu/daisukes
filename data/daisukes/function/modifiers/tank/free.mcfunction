# As a player not turning (or riding): moves as usual. If they were turning, the brake goes (release); and once a
# second it's removed anyway, in case it stayed without the tag
execute if entity @s[tag=daisukes.tk_turn] run function daisukes:modifiers/tank/release
execute if score #clock daisukes.tk matches 0 run attribute @s minecraft:movement_speed modifier remove daisukes:tank_turn
