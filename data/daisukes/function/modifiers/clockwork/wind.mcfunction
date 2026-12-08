# As a player turning right: winding = degrees x 5/3 (one turn, 25 %)
scoreboard players operation #w daisukes.cw = #d daisukes.cw
scoreboard players operation #w daisukes.cw *= #5 daisukes.cw
scoreboard players operation #w daisukes.cw /= #3 daisukes.cw
function daisukes:modifiers/clockwork/wind_one
# If a friend is right in front, back turned (within 1 block of the point 0.8 blocks behind them): winds them too
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator,distance=0.01..2.5] at @s rotated ~ 0 positioned ^ ^ ^-0.8 if entity @a[tag=daisukes.cw_me,distance=..1] run function daisukes:modifiers/clockwork/wind_one
