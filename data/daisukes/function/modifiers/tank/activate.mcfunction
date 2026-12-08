# Tanks. Keys are read with the player's input predicate. A/D: the camera turns (rotate) and the player doesn't move
# while turning (speed x 0): Minecraft moves players on the client and the only thing the server can slow is speed,
# which also narrows the FOV. Shift: a mine (block_display) at the feet. Jump: they explode
scoreboard objectives add daisukes.tk dummy
scoreboard objectives add daisukes.tk_id dummy
scoreboard objectives add daisukes.tk_n dummy
scoreboard objectives add daisukes.tk_jump minecraft.custom:minecraft.jump

# =====================================================================
#  SETTINGS (read on activation: after changing them, /reload and activate it again)
# =====================================================================
# A/D turning, in tenths of a degree per tick (45 = 4.5 degrees: a full turn in 4 s). The first two ticks turn a third
# and two thirds, so a short tap is a small turn
scoreboard players set #turn daisukes.tk 45
# Movement allowed while turning, in % (0 = pivots in place. Higher narrows the FOV less but slides sideways)
scoreboard players set #turn_move daisukes.tk 0
# Mines per player at once
scoreboard players set #max_mines daisukes.tk 5
# Explosion power, in tenths (30 = 3, like a creeper; TNT is 4)
scoreboard players set #power daisukes.tk 30
# Ticks from the jump until the first mine explodes, and from one to the next (0 = all at once)
scoreboard players set #fuse daisukes.tk 10
scoreboard players set #chain daisukes.tk 3
# =====================================================================

execute if score #turn daisukes.tk matches ..4 run scoreboard players set #turn daisukes.tk 5
execute if score #turn daisukes.tk matches 181.. run scoreboard players set #turn daisukes.tk 180
execute if score #turn_move daisukes.tk matches ..-1 run scoreboard players set #turn_move daisukes.tk 0
execute if score #turn_move daisukes.tk matches 101.. run scoreboard players set #turn_move daisukes.tk 100
execute if score #max_mines daisukes.tk matches ..0 run scoreboard players set #max_mines daisukes.tk 1
execute if score #max_mines daisukes.tk matches 65.. run scoreboard players set #max_mines daisukes.tk 64
execute if score #power daisukes.tk matches ..0 run scoreboard players set #power daisukes.tk 1
execute if score #power daisukes.tk matches 1281.. run scoreboard players set #power daisukes.tk 1280
execute if score #fuse daisukes.tk matches ..-1 run scoreboard players set #fuse daisukes.tk 0
execute if score #fuse daisukes.tk matches 101.. run scoreboard players set #fuse daisukes.tk 100
execute if score #chain daisukes.tk matches ..-1 run scoreboard players set #chain daisukes.tk 0
execute if score #chain daisukes.tk matches 41.. run scoreboard players set #chain daisukes.tk 40

# Degrees of each turning tick (config.left and config.right: {a, b, c}, negative to the left) and the speed modifier
# while turning (config.move = #turn_move / 100 - 1)
scoreboard players set #2 daisukes.tk 2
scoreboard players set #3 daisukes.tk 3
scoreboard players set #4 daisukes.tk 4
scoreboard players set #5 daisukes.tk 5
scoreboard players operation #t1 daisukes.tk = #turn daisukes.tk
scoreboard players operation #t1 daisukes.tk /= #3 daisukes.tk
scoreboard players operation #t2 daisukes.tk = #t1 daisukes.tk
scoreboard players operation #t2 daisukes.tk *= #2 daisukes.tk
execute store result storage daisukes:tank config.left.a float -0.1 run scoreboard players get #t1 daisukes.tk
execute store result storage daisukes:tank config.left.b float -0.1 run scoreboard players get #t2 daisukes.tk
execute store result storage daisukes:tank config.left.c float -0.1 run scoreboard players get #turn daisukes.tk
execute store result storage daisukes:tank config.right.a float 0.1 run scoreboard players get #t1 daisukes.tk
execute store result storage daisukes:tank config.right.b float 0.1 run scoreboard players get #t2 daisukes.tk
execute store result storage daisukes:tank config.right.c float 0.1 run scoreboard players get #turn daisukes.tk
scoreboard players operation #m daisukes.tk = #turn_move daisukes.tk
scoreboard players remove #m daisukes.tk 100
execute store result storage daisukes:tank config.move float 0.01 run scoreboard players get #m daisukes.tk

# Ids, turns and jumps from an earlier activation (if the world closed with the modifier active) go
scoreboard players reset * daisukes.tk_id
scoreboard players reset * daisukes.tk_n
scoreboard players reset * daisukes.tk_jump
scoreboard players set #clock daisukes.tk 0
scoreboard players set #next daisukes.tk 0
scoreboard players set #lit daisukes.tk 0
function daisukes:modifiers/tank/clear
execute as @a at @s run function daisukes:modifiers/tank/intro
