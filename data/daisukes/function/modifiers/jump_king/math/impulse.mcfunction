# As the player: their velocity becomes jk_vx, jk_vy, jk_vz (ten-thousandths of a block/tick), right now. The push adds
# to the velocity the server thinks they have (Motion) and the client gets the sum: that's why it's subtracted
execute store result score #X daisukes.jk run data get entity @s Motion[0] 10000
execute store result score #Y daisukes.jk run data get entity @s Motion[1] 10000
execute store result score #Z daisukes.jk run data get entity @s Motion[2] 10000
scoreboard players operation #X daisukes.jk *= #-1 daisukes.jk
scoreboard players operation #X daisukes.jk += @s daisukes.jk_vx
scoreboard players operation #Y daisukes.jk *= #-1 daisukes.jk
scoreboard players operation #Y daisukes.jk += @s daisukes.jk_vy
scoreboard players operation #Z daisukes.jk *= #-1 daisukes.jk
scoreboard players operation #Z daisukes.jk += @s daisukes.jk_vz
execute if score #X daisukes.jk matches 100001.. run scoreboard players set #X daisukes.jk 100000
execute if score #X daisukes.jk matches ..-100001 run scoreboard players set #X daisukes.jk -100000
execute if score #Y daisukes.jk matches 100001.. run scoreboard players set #Y daisukes.jk 100000
execute if score #Y daisukes.jk matches ..-100001 run scoreboard players set #Y daisukes.jk -100000
execute if score #Z daisukes.jk matches 100001.. run scoreboard players set #Z daisukes.jk 100000
execute if score #Z daisukes.jk matches ..-100001 run scoreboard players set #Z daisukes.jk -100000
# Enchantments push along local axes (those of ^ ^ ^), which tilt with the head. Looking straight up or down the game
# confuses them (MC-303789): the head is raised or lowered one degree
execute store result score #ang daisukes.jk run data get entity @s Rotation[1] 10
execute if score #ang daisukes.jk matches 899.. run rotate @s ~ 89
execute if score #ang daisukes.jk matches ..-899 run rotate @s ~ -89
execute if score #ang daisukes.jk matches 899.. run scoreboard players set #ang daisukes.jk 890
execute if score #ang daisukes.jk matches ..-899 run scoreboard players set #ang daisukes.jk -890
function daisukes:modifiers/jump_king/math/trig
scoreboard players operation #sp daisukes.jk = #sin daisukes.jk
scoreboard players operation #cp daisukes.jk = #cos daisukes.jk
execute store result score #ang daisukes.jk run data get entity @s Rotation[0] 10
function daisukes:modifiers/jump_king/math/trig
# Horizontal look: H = -X sin + Z cos. Left L = X cos + Z sin; forward F = H cp - Y sp; up U = H sp + Y cp (sin and cos
# of the horizontal angle; sp and cp, of the pitch)
scoreboard players operation #H daisukes.jk = #Z daisukes.jk
scoreboard players operation #H daisukes.jk *= #cos daisukes.jk
scoreboard players operation #n daisukes.jk = #X daisukes.jk
scoreboard players operation #n daisukes.jk *= #sin daisukes.jk
scoreboard players operation #H daisukes.jk -= #n daisukes.jk
scoreboard players operation #H daisukes.jk /= #10000 daisukes.jk
scoreboard players operation #L daisukes.jk = #X daisukes.jk
scoreboard players operation #L daisukes.jk *= #cos daisukes.jk
scoreboard players operation #n daisukes.jk = #Z daisukes.jk
scoreboard players operation #n daisukes.jk *= #sin daisukes.jk
scoreboard players operation #L daisukes.jk += #n daisukes.jk
scoreboard players operation #L daisukes.jk /= #10000 daisukes.jk
scoreboard players operation #F daisukes.jk = #H daisukes.jk
scoreboard players operation #F daisukes.jk *= #cp daisukes.jk
scoreboard players operation #n daisukes.jk = #Y daisukes.jk
scoreboard players operation #n daisukes.jk *= #sp daisukes.jk
scoreboard players operation #F daisukes.jk -= #n daisukes.jk
scoreboard players operation #F daisukes.jk /= #10000 daisukes.jk
scoreboard players operation #U daisukes.jk = #H daisukes.jk
scoreboard players operation #U daisukes.jk *= #sp daisukes.jk
scoreboard players operation #n daisukes.jk = #Y daisukes.jk
scoreboard players operation #n daisukes.jk *= #cp daisukes.jk
scoreboard players operation #U daisukes.jk += #n daisukes.jk
scoreboard players operation #U daisukes.jk /= #10000 daisukes.jk
function daisukes:modifiers/jump_king/math/push
