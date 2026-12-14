# Snake. Each player has a tail of segments (one-block block_displays, self-lit and outlined) on the squares they passed.
# The feet column (x, z) is tracked: when it changes, the square they leave (at the height they were) becomes the newest
# segment and, if the tail is already at its length, the oldest one disappears. Jumping in place, pillaring or falling
# straight down don't advance the tail. A new segment doesn't hurt until its owner stops touching it (otherwise every
# step would hurt); after that it hurts anyone who touches it with any part of the body (its owner included)
#  daisukes.sn: global values and settings   daisukes.sn_id: id of each player and owner of each segment
#  daisukes.sn_seq: segment order (player: the counter)   daisukes.sn_len: each player's tail length
#  daisukes.sn_x, _y, _z, _dim: each player's last square   daisukes.sn_cd: bite cooldown
#  daisukes.sn_t: countdown of segments disappearing or flashing
scoreboard objectives add daisukes.sn dummy
scoreboard objectives add daisukes.sn_id dummy
scoreboard objectives add daisukes.sn_seq dummy
scoreboard objectives add daisukes.sn_len dummy
scoreboard objectives add daisukes.sn_x dummy
scoreboard objectives add daisukes.sn_y dummy
scoreboard objectives add daisukes.sn_z dummy
scoreboard objectives add daisukes.sn_dim dummy
scoreboard objectives add daisukes.sn_cd dummy
scoreboard objectives add daisukes.sn_t dummy
# Deaths (the tail disappears and starts over where they respawn) and cake slices (they grow the tail too)
scoreboard objectives add daisukes.sn_dead deathCount
scoreboard objectives add daisukes.sn_cake minecraft.custom:minecraft.eat_cake_slice

# =====================================================================
#  SETTINGS (read on activation: after changing them, /reload and activate it again)
# =====================================================================
# Tail length, in blocks: at the start, how much it grows each time you eat and the max
scoreboard players set #start daisukes.sn 10
scoreboard players set #grow daisukes.sn 5
scoreboard players set #max daisukes.sn 100
# Damage of each bite, in half hearts (4 = 2 hearts). Magic type: armor doesn't reduce it (protection does)
scoreboard players set #damage daisukes.sn 6
# Ticks before a tail can hurt you again
scoreboard players set #cooldown daisukes.sn 1
# Longest jump, in blocks from one tick to the next, that still fills the tail in between (sprinting on ice, Ender
# Step...). A longer jump is a teleport (pearl, Ender Syndrome...): no segments and the tail stays where it was
scoreboard players set #fill daisukes.sn 10
# Glowing colored outline (visible through walls): 1 yes, 0 no
scoreboard players set #glow daisukes.sn 0
# Tail block and outline color (RGB integer: 3800852 = #39FF14, neon green)
data modify storage daisukes:snake config set value {block: "minecraft:lime_concrete", color: 3800852}
# =====================================================================

execute if score #start daisukes.sn matches ..0 run scoreboard players set #start daisukes.sn 1
execute if score #start daisukes.sn matches 101.. run scoreboard players set #start daisukes.sn 100
execute if score #grow daisukes.sn matches ..-1 run scoreboard players set #grow daisukes.sn 0
execute if score #grow daisukes.sn matches 101.. run scoreboard players set #grow daisukes.sn 100
execute if score #max daisukes.sn matches 101.. run scoreboard players set #max daisukes.sn 100
execute if score #max daisukes.sn < #start daisukes.sn run scoreboard players operation #max daisukes.sn = #start daisukes.sn
execute if score #damage daisukes.sn matches ..-1 run scoreboard players set #damage daisukes.sn 0
execute if score #damage daisukes.sn matches 101.. run scoreboard players set #damage daisukes.sn 100
execute if score #cooldown daisukes.sn matches ..0 run scoreboard players set #cooldown daisukes.sn 1
execute if score #cooldown daisukes.sn matches 201.. run scoreboard players set #cooldown daisukes.sn 200
execute if score #fill daisukes.sn matches ..0 run scoreboard players set #fill daisukes.sn 1
execute if score #fill daisukes.sn matches 9.. run scoreboard players set #fill daisukes.sn 8
execute unless score #glow daisukes.sn matches 0 run scoreboard players set #glow daisukes.sn 1
execute store result storage daisukes:snake config.damage int 1 run scoreboard players get #damage daisukes.sn
execute store result storage daisukes:snake config.glow int 1 run scoreboard players get #glow daisukes.sn
scoreboard players set #2 daisukes.sn 2

# Nothing from an earlier activation (if the world closed with the modifier active): no tails, ids or squares
function daisukes:modifiers/snake/clear
scoreboard players reset * daisukes.sn_id
scoreboard players reset * daisukes.sn_seq
scoreboard players reset * daisukes.sn_len
scoreboard players reset * daisukes.sn_x
scoreboard players reset * daisukes.sn_y
scoreboard players reset * daisukes.sn_z
scoreboard players reset * daisukes.sn_dim
scoreboard players reset * daisukes.sn_cd
scoreboard players reset * daisukes.sn_t
scoreboard players reset * daisukes.sn_dead
scoreboard players reset * daisukes.sn_cake
scoreboard players set #next daisukes.sn 0
scoreboard players set #clock daisukes.sn 0
execute as @a at @s run function daisukes:modifiers/snake/intro
