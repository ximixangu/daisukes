# World Edit. The world is split into cubic cells of #size blocks (corners at multiples of #size). Every #every seconds,
# each player gets a pair of boxes in two of the 6 cells next to theirs (not where someone is or another box already
# is). After #delay seconds all blocks swap: three clones through a vault far away (x and z = 29998976, in the
# Overworld, forceloaded; Ctrl+Z uses another one next to it). Entities don't move: whoever is inside finds the new
# blocks around them
#  daisukes.we: global values   daisukes.we_t: countdown (player: next pair; box: swap)
#  daisukes.we_id: each box's pair
scoreboard objectives add daisukes.we dummy
scoreboard objectives add daisukes.we_t dummy
scoreboard objectives add daisukes.we_id dummy

# =====================================================================
#  SETTINGS (read on activation: after changing them, /reload and activate it again)
# =====================================================================
# Box size, in blocks (16 = like a chunk section; 8, smaller). Between 4 and 32 (32 is heavy: 4 operations of 32768
# blocks per swap)
scoreboard players set #size daisukes.we 12
# How often a new pair appears around each player, in seconds
scoreboard players set #every daisukes.we 15
# Seconds from appearing until they swap
scoreboard players set #delay daisukes.we 4
# =====================================================================

execute if score #size daisukes.we matches ..3 run scoreboard players set #size daisukes.we 4
execute if score #size daisukes.we matches 33.. run scoreboard players set #size daisukes.we 32
execute if score #every daisukes.we matches ..0 run scoreboard players set #every daisukes.we 1
execute if score #every daisukes.we matches 3601.. run scoreboard players set #every daisukes.we 3600
execute if score #delay daisukes.we matches ..0 run scoreboard players set #delay daisukes.we 1
execute if score #delay daisukes.we matches 121.. run scoreboard players set #delay daisukes.we 120

# In ticks, and the size minus 1 (#d: from the bottom corner to the top one)
scoreboard players set #4 daisukes.we 4
scoreboard players set #20 daisukes.we 20
scoreboard players operation #every_t daisukes.we = #every daisukes.we
scoreboard players operation #every_t daisukes.we *= #20 daisukes.we
scoreboard players operation #delay_t daisukes.we = #delay daisukes.we
scoreboard players operation #delay_t daisukes.we *= #20 daisukes.we
scoreboard players operation #d daisukes.we = #size daisukes.we
scoreboard players remove #d daisukes.we 1
execute store result storage daisukes:world_edit try.d int 1 run scoreboard players get #d daisukes.we

# Edges (box/edges): 0.1 thick, start at -0.05 or at size-0.05 and are size+0.1 long
scoreboard players set #100 daisukes.we 100
scoreboard players operation #m daisukes.we = #size daisukes.we
scoreboard players operation #m daisukes.we *= #100 daisukes.we
data modify storage daisukes:world_edit config.blue set value {n: -0.05f, t: 0.1f, block: "minecraft:blue_concrete", color: 3368703}
scoreboard players add #m daisukes.we 10
execute store result storage daisukes:world_edit config.blue.l float 0.01 run scoreboard players get #m daisukes.we
scoreboard players remove #m daisukes.we 15
execute store result storage daisukes:world_edit config.blue.f float 0.01 run scoreboard players get #m daisukes.we
data modify storage daisukes:world_edit config.red set from storage daisukes:world_edit config.blue
data modify storage daisukes:world_edit config.red merge value {block: "minecraft:red_concrete", color: 16724787}
# Box center (size/2) and particle spread (size/4)
execute store result storage daisukes:world_edit config.fx.half float 0.5 run scoreboard players get #size daisukes.we
execute store result storage daisukes:world_edit config.fx.spread float 0.25 run scoreboard players get #size daisukes.we
# Vault: from (29998976, 200, 29998976) to +#d
data modify storage daisukes:world_edit config.vault set value {vx: 29998976, vy: 200, vz: 29998976}
scoreboard players set #v daisukes.we 29998976
scoreboard players operation #v daisukes.we += #d daisukes.we
execute store result storage daisukes:world_edit config.vault.vx2 int 1 run scoreboard players get #v daisukes.we
execute store result storage daisukes:world_edit config.vault.vz2 int 1 run scoreboard players get #v daisukes.we
scoreboard players set #v daisukes.we 200
scoreboard players operation #v daisukes.we += #d daisukes.we
execute store result storage daisukes:world_edit config.vault.vy2 int 1 run scoreboard players get #v daisukes.we

# The vault (4 chunks: the max size fits) stays loaded while it lasts
execute in minecraft:overworld run forceload add 29998976 29998976 29999007 29999007
data modify storage daisukes:world_edit vault set value 1b

# Nothing from an earlier activation; everyone's first pair in 3 s
function daisukes:modifiers/world_edit/clear
scoreboard players reset * daisukes.we_t
scoreboard players reset * daisukes.we_id
scoreboard players set #next daisukes.we 0
scoreboard players set #live daisukes.we 0
scoreboard players set #clock daisukes.we 0
scoreboard players set @a daisukes.we_t 60
execute as @a at @s run function daisukes:modifiers/world_edit/intro
