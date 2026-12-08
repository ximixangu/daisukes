# As the player: their velocity becomes #vx, #vy, #vz (ten-thousandths of a block/tick), right now. The push adds to the
# velocity the server thinks they have (Motion) and the client gets the sum: that's why it's subtracted
execute store result score #X daisukes.slimey run data get entity @s Motion[0] 10000
execute store result score #Y daisukes.slimey run data get entity @s Motion[1] 10000
execute store result score #Z daisukes.slimey run data get entity @s Motion[2] 10000
scoreboard players operation #X daisukes.slimey *= #-1 daisukes.slimey
scoreboard players operation #X daisukes.slimey += #vx daisukes.slimey
scoreboard players operation #Y daisukes.slimey *= #-1 daisukes.slimey
scoreboard players operation #Y daisukes.slimey += #vy daisukes.slimey
scoreboard players operation #Z daisukes.slimey *= #-1 daisukes.slimey
scoreboard players operation #Z daisukes.slimey += #vz daisukes.slimey
# Caps: 10 blocks/tick sideways and 12.8 up or down (what the enchantments can do), so the products below don't
# overflow. Upward needs more slack: on landing the server still thinks they're falling
execute if score #X daisukes.slimey matches 100001.. run scoreboard players set #X daisukes.slimey 100000
execute if score #X daisukes.slimey matches ..-100001 run scoreboard players set #X daisukes.slimey -100000
execute if score #Y daisukes.slimey matches 128001.. run scoreboard players set #Y daisukes.slimey 128000
execute if score #Y daisukes.slimey matches ..-128001 run scoreboard players set #Y daisukes.slimey -128000
execute if score #Z daisukes.slimey matches 100001.. run scoreboard players set #Z daisukes.slimey 100000
execute if score #Z daisukes.slimey matches ..-100001 run scoreboard players set #Z daisukes.slimey -100000
# Enchantments push along local axes (those of ^ ^ ^), which tilt with the head. Looking straight up or down the game
# confuses them (MC-303789): the head is raised or lowered one degree
execute store result score #ang daisukes.slimey run data get entity @s Rotation[1] 10
execute if score #ang daisukes.slimey matches 899.. run rotate @s ~ 89
execute if score #ang daisukes.slimey matches ..-899 run rotate @s ~ -89
execute if score #ang daisukes.slimey matches 899.. run scoreboard players set #ang daisukes.slimey 890
execute if score #ang daisukes.slimey matches ..-899 run scoreboard players set #ang daisukes.slimey -890
function daisukes:modifiers/slimey/math/trig
scoreboard players operation #sp daisukes.slimey = #sin daisukes.slimey
scoreboard players operation #cp daisukes.slimey = #cos daisukes.slimey
execute store result score #ang daisukes.slimey run data get entity @s Rotation[0] 10
function daisukes:modifiers/slimey/math/trig
# Horizontal look: H = -X sin + Z cos. Left L = X cos + Z sin; forward F = H cp - Y sp; up U = H sp + Y cp (sin and cos
# of the horizontal angle; sp and cp, of the pitch)
scoreboard players operation #H daisukes.slimey = #Z daisukes.slimey
scoreboard players operation #H daisukes.slimey *= #cos daisukes.slimey
scoreboard players operation #n daisukes.slimey = #X daisukes.slimey
scoreboard players operation #n daisukes.slimey *= #sin daisukes.slimey
scoreboard players operation #H daisukes.slimey -= #n daisukes.slimey
scoreboard players operation #H daisukes.slimey /= #10000 daisukes.slimey
scoreboard players operation #L daisukes.slimey = #X daisukes.slimey
scoreboard players operation #L daisukes.slimey *= #cos daisukes.slimey
scoreboard players operation #n daisukes.slimey = #Z daisukes.slimey
scoreboard players operation #n daisukes.slimey *= #sin daisukes.slimey
scoreboard players operation #L daisukes.slimey += #n daisukes.slimey
scoreboard players operation #L daisukes.slimey /= #10000 daisukes.slimey
scoreboard players operation #F daisukes.slimey = #H daisukes.slimey
scoreboard players operation #F daisukes.slimey *= #cp daisukes.slimey
scoreboard players operation #n daisukes.slimey = #Y daisukes.slimey
scoreboard players operation #n daisukes.slimey *= #sp daisukes.slimey
scoreboard players operation #F daisukes.slimey -= #n daisukes.slimey
scoreboard players operation #F daisukes.slimey /= #10000 daisukes.slimey
scoreboard players operation #U daisukes.slimey = #H daisukes.slimey
scoreboard players operation #U daisukes.slimey *= #sp daisukes.slimey
scoreboard players operation #n daisukes.slimey = #Y daisukes.slimey
scoreboard players operation #n daisukes.slimey *= #cp daisukes.slimey
scoreboard players operation #U daisukes.slimey += #n daisukes.slimey
scoreboard players operation #U daisukes.slimey /= #10000 daisukes.slimey
function daisukes:modifiers/slimey/math/push
