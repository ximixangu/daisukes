scoreboard players add #time daisukes.shift 1
# Joining during the intro: cleans leftovers from an earlier game
execute as @e[type=player,gamemode=!creative,gamemode=!spectator] unless score @s daisukes.shift_uid = @s daisukes.shift_uid at @s run function daisukes:modifiers/hotbar_shift/first
# 1) The hotbar row slides #num slots and slowly brakes
execute if score #time daisukes.shift <= #roll daisukes.shift run function daisukes:modifiers/hotbar_shift/intro/reel
execute as @e[type=player] at @s anchored eyes positioned ^ ^ ^ run function daisukes:modifiers/hotbar_shift/intro/follow
# 2) Hard stop: chord and sparks
execute if score #time daisukes.shift = #roll daisukes.shift run function daisukes:modifiers/hotbar_shift/intro/lock
# 3) The row flies to the hotbar and 4) the illusion begins
scoreboard players operation #k daisukes.shift = #time daisukes.shift
scoreboard players operation #k daisukes.shift -= #roll daisukes.shift
execute if score #k daisukes.shift matches 14 run function daisukes:modifiers/hotbar_shift/intro/fly
execute if score #k daisukes.shift matches 23.. run function daisukes:modifiers/hotbar_shift/intro/end
