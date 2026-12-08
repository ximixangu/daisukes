# As a still player jumping with #hf forward, #hl to the left (by where they look) and #v up. In the world, forward is
# (-sin, cos) and left (cos, sin), with the horizontal angle
execute store result score #ang daisukes.jk run data get entity @s Rotation[0] 10
function daisukes:modifiers/jump_king/math/trig
scoreboard players operation @s daisukes.jk_vx = #hl daisukes.jk
scoreboard players operation @s daisukes.jk_vx *= #cos daisukes.jk
scoreboard players operation #n daisukes.jk = #hf daisukes.jk
scoreboard players operation #n daisukes.jk *= #sin daisukes.jk
scoreboard players operation @s daisukes.jk_vx -= #n daisukes.jk
scoreboard players operation @s daisukes.jk_vx /= #10000 daisukes.jk
scoreboard players operation @s daisukes.jk_vz = #hf daisukes.jk
scoreboard players operation @s daisukes.jk_vz *= #cos daisukes.jk
scoreboard players operation #n daisukes.jk = #hl daisukes.jk
scoreboard players operation #n daisukes.jk *= #sin daisukes.jk
scoreboard players operation @s daisukes.jk_vz += #n daisukes.jk
scoreboard players operation @s daisukes.jk_vz /= #10000 daisukes.jk
scoreboard players operation @s daisukes.jk_vy = #v daisukes.jk
scoreboard players operation @s daisukes.jk_ox = @s daisukes.jk_vx
scoreboard players operation @s daisukes.jk_oz = @s daisukes.jk_vz
function daisukes:modifiers/jump_king/math/impulse

# The flight: where it starts, the highest point, where they were (horizontal in tenths of a block, so far jumps don't
# overflow) and gravity (to predict velocity and detect ceilings and walls)
execute store result score @s daisukes.jk_g run attribute @s minecraft:gravity get 10000
execute store result score @s daisukes.jk_y0 run data get entity @s Pos[1] 100
scoreboard players operation @s daisukes.jk_ym = @s daisukes.jk_y0
scoreboard players operation @s daisukes.jk_yl = @s daisukes.jk_y0
execute store result score @s daisukes.jk_xl run data get entity @s Pos[0] 10
execute store result score @s daisukes.jk_zl run data get entity @s Pos[2] 10
scoreboard players set @s daisukes.jk_t 1
scoreboard players set @s daisukes.jk_cx 0
scoreboard players set @s daisukes.jk_cy 0
scoreboard players set @s daisukes.jk_cz 0
# The first tick they're still on the ground (as in any jump): holding WASD moves them a bit (jk_acc: velocity x 0.216 /
# friction^3), and then horizontal velocity stays at 54.6 % (on ice, 89 %; on slime, 73 %). Then, in the air, 91 %
scoreboard players set @s daisukes.jk_fr 546
scoreboard players set #kg daisukes.jk 1000
execute if block ~ ~-0.5 ~ #minecraft:ice run scoreboard players set @s daisukes.jk_fr 892
execute if block ~ ~-0.5 ~ #minecraft:ice run scoreboard players set #kg daisukes.jk 230
execute if block ~ ~-0.5 ~ minecraft:blue_ice run scoreboard players set @s daisukes.jk_fr 900
execute if block ~ ~-0.5 ~ minecraft:blue_ice run scoreboard players set #kg daisukes.jk 223
execute if block ~ ~-0.5 ~ minecraft:slime_block run scoreboard players set @s daisukes.jk_fr 728
execute if block ~ ~-0.5 ~ minecraft:slime_block run scoreboard players set #kg daisukes.jk 422
execute store result score @s daisukes.jk_acc run attribute @s minecraft:movement_speed get 10000
scoreboard players operation @s daisukes.jk_acc *= #kg daisukes.jk
scoreboard players operation @s daisukes.jk_acc /= #1000 daisukes.jk
tag @s remove daisukes.jk_air
tag @s remove daisukes.jk_top
# The fall counts from the very top: what the jump rises is forgiven, and only what goes below the takeoff height
# hurts (as without Jump King)
function daisukes:modifiers/jump_king/math/apex
execute store result storage daisukes:jump_king fall.h double 0.0001 run scoreboard players get #y daisukes.jk
function daisukes:modifiers/jump_king/fall_set with storage daisukes:jump_king fall
