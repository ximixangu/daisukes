# Power Plants. Around each player in survival or adventure, patches of creeper sprouts come up (patch/), on real soil
# (#daisukes:power_plants/soil) and in sight. A sprout (daisukes.plant_root) is a small creeper with no AI: it doesn't
# move or explode, and has half a heart (one hit pulls it up). It grows 1 % every #root_step ticks and, at a creeper's
# size, it uproots itself (grow/bloom) and comes for you. Uprooted (daisukes.plant_grown), it keeps growing 1 % every
# #grow_step ticks up to #max_size, and at each stage (normal, big, giant) it explodes harder, with a longer fuse, more
# health and less speed (cfg.stage1-3). When it explodes, the effect cloud it leaves (it carries the luck effect, which
# tells the stage) scatters gunpowder grains (boom/); the ones nobody picks up that land on real soil take root after
# 3 s (seed/). Normal creepers near players join the garden too (adopt). When it ends, the whole garden wilts (clear).
#
#  daisukes.plant: settings and global values (#...), and each player's countdown to their next patch
#  daisukes.plant_n: patches that have come up for each player (the more, the bigger)
#  daisukes.plant_s: size of each garden creeper, in hundredths (100 = a normal creeper)
#  daisukes.plant_g: stage of each garden creeper (0 sprout, 1 normal, 2 big, 3 giant)
#  daisukes.plant_a: ticks each gunpowder grain has existed | daisukes.plant_t: ticks it has been on the ground
# Tags: daisukes.plant (the whole garden), plant_root (sprout), plant_grown (uprooted), plant_charged (charged),
# plant_new (temporary), plant_seed (gunpowder grain), plant_skip (creeper with a name or no AI: left alone),
# plant_cloud (effect cloud already checked)
scoreboard objectives add daisukes.plant dummy
scoreboard objectives add daisukes.plant_n dummy
scoreboard objectives add daisukes.plant_s dummy
scoreboard objectives add daisukes.plant_g dummy
scoreboard objectives add daisukes.plant_a dummy
scoreboard objectives add daisukes.plant_t dummy

# ================================ SETTINGS ================================
# Sprout patches, for each player: ticks until the first one (60 = 3 s) and between one and the next (at random
# between #gap_min and #gap_max: 140-180 = 7-9 s)
scoreboard players set #first daisukes.plant 60
scoreboard players set #gap_min daisukes.plant 140
scoreboard players set #gap_max daisukes.plant 180
# Sprouts in the first patch, every how many patches there's one more, and how many at most (1, 1, 1, 2, 2, 2, 3...)
scoreboard players set #patch daisukes.plant 1
scoreboard players set #grow daisukes.plant 3
scoreboard players set #patch_max daisukes.plant 3
# Distance (blocks) from the player to the patch
scoreboard players set #dmin daisukes.plant 5
scoreboard players set #dmax daisukes.plant 14
# Caps, within 48 blocks of a player: rooted sprouts, and garden creepers in total. Patches only fill up what's
# missing, and gunpowder grains that don't fit stay as normal gunpowder
scoreboard players set #roots_max daisukes.plant 8
scoreboard players set #garden_max daisukes.plant 14
# Size of a sprout when it comes up, in hundredths of a creeper (30 = 0.3), and ticks to grow 1 % while rooted
# (4: from 30 to 100 in 280 ticks, 14 s)
scoreboard players set #seed_size daisukes.plant 30
scoreboard players set #root_step daisukes.plant 4
# Once uprooted: ticks to grow 1 % (12: from 100 to 200 in 60 s) and maximum size (200 = twice a creeper)
scoreboard players set #grow_step daisukes.plant 12
scoreboard players set #max_size daisukes.plant 200
# Size from which it's big (stage 2) and giant (stage 3)
scoreboard players set #stage2 daisukes.plant 135
scoreboard players set #stage3 daisukes.plant 170
# Each stage: explosion radius (r; a creeper 3, TNT 4), radius when charged (rc: lightning, or Overcharge, doubles
# the explosion; with 3 it's 6, like any charged creeper), fuse in ticks (fuse; 30 = 1.5 s), health (hp) and speed
# (speed; a creeper, 0.25). Integers, except speed; r and rc up to 127
data modify storage daisukes:power_plants cfg.stage1 set value {r: 3, rc: 3, fuse: 30, hp: 20, speed: 0.25}
data modify storage daisukes:power_plants cfg.stage2 set value {r: 4, rc: 3, fuse: 40, hp: 30, speed: 0.22}
data modify storage daisukes:power_plants cfg.stage3 set value {r: 5, rc: 3, fuse: 50, hp: 40, speed: 0.19}
# Distance (blocks) at which an uprooted creeper sees and follows you (a normal creeper: 16)
data modify storage daisukes:power_plants cfg.follow set value 32
# Gunpowder grains each explosion scatters by stage, and ticks on the ground until a grain takes root (60 = 3 s)
scoreboard players set #seeds1 daisukes.plant 2
scoreboard players set #seeds2 daisukes.plant 3
scoreboard players set #seeds3 daisukes.plant 4
scoreboard players set #take_root daisukes.plant 60
# ==========================================================================

# Out-of-range values
execute if score #first daisukes.plant matches ..0 run scoreboard players set #first daisukes.plant 1
execute if score #gap_min daisukes.plant matches ..19 run scoreboard players set #gap_min daisukes.plant 20
execute if score #gap_max daisukes.plant < #gap_min daisukes.plant run scoreboard players operation #gap_max daisukes.plant = #gap_min daisukes.plant
execute if score #patch daisukes.plant matches ..0 run scoreboard players set #patch daisukes.plant 1
execute if score #grow daisukes.plant matches ..0 run scoreboard players set #grow daisukes.plant 1
execute if score #patch_max daisukes.plant < #patch daisukes.plant run scoreboard players operation #patch_max daisukes.plant = #patch daisukes.plant
execute if score #patch_max daisukes.plant matches 11.. run scoreboard players set #patch_max daisukes.plant 10
execute if score #dmin daisukes.plant matches ..2 run scoreboard players set #dmin daisukes.plant 3
execute if score #dmin daisukes.plant matches 33.. run scoreboard players set #dmin daisukes.plant 32
execute if score #dmax daisukes.plant < #dmin daisukes.plant run scoreboard players operation #dmax daisukes.plant = #dmin daisukes.plant
execute if score #dmax daisukes.plant matches 33.. run scoreboard players set #dmax daisukes.plant 32
execute if score #roots_max daisukes.plant matches ..-1 run scoreboard players set #roots_max daisukes.plant 0
execute if score #garden_max daisukes.plant matches ..-1 run scoreboard players set #garden_max daisukes.plant 0
execute if score #seed_size daisukes.plant matches ..6 run scoreboard players set #seed_size daisukes.plant 7
execute if score #seed_size daisukes.plant matches 100.. run scoreboard players set #seed_size daisukes.plant 99
execute if score #root_step daisukes.plant matches ..0 run scoreboard players set #root_step daisukes.plant 1
execute if score #grow_step daisukes.plant matches ..0 run scoreboard players set #grow_step daisukes.plant 1
execute if score #max_size daisukes.plant matches ..99 run scoreboard players set #max_size daisukes.plant 100
execute if score #max_size daisukes.plant matches 1601.. run scoreboard players set #max_size daisukes.plant 1600
execute if score #stage2 daisukes.plant matches ..100 run scoreboard players set #stage2 daisukes.plant 101
execute if score #stage3 daisukes.plant < #stage2 daisukes.plant run scoreboard players operation #stage3 daisukes.plant = #stage2 daisukes.plant
execute if score #seeds1 daisukes.plant matches ..-1 run scoreboard players set #seeds1 daisukes.plant 0
execute if score #seeds2 daisukes.plant matches ..-1 run scoreboard players set #seeds2 daisukes.plant 0
execute if score #seeds3 daisukes.plant matches ..-1 run scoreboard players set #seeds3 daisukes.plant 0
execute if score #seeds1 daisukes.plant matches 11.. run scoreboard players set #seeds1 daisukes.plant 10
execute if score #seeds2 daisukes.plant matches 11.. run scoreboard players set #seeds2 daisukes.plant 10
execute if score #seeds3 daisukes.plant matches 11.. run scoreboard players set #seeds3 daisukes.plant 10
execute if score #take_root daisukes.plant matches ..0 run scoreboard players set #take_root daisukes.plant 1

# Derived: width of the random intervals, sprout size (for summon), when it starts to wiggle (the last 12 %)
# and constants
scoreboard players operation #gap_span daisukes.plant = #gap_max daisukes.plant
scoreboard players operation #gap_span daisukes.plant -= #gap_min daisukes.plant
scoreboard players add #gap_span daisukes.plant 1
scoreboard players operation #d_span daisukes.plant = #dmax daisukes.plant
scoreboard players operation #d_span daisukes.plant -= #dmin daisukes.plant
scoreboard players add #d_span daisukes.plant 1
execute store result storage daisukes:power_plants cfg.seed double 0.01 run scoreboard players get #seed_size daisukes.plant
scoreboard players set #twitch daisukes.plant 88
scoreboard players set #2 daisukes.plant 2
scoreboard players set #10 daisukes.plant 10
scoreboard players set #17 daisukes.plant 17
data modify storage daisukes:power_plants fling set value [0.0d, 0.0d, 0.0d]
scoreboard players set #clock daisukes.plant 0
scoreboard players set #sec daisukes.plant 0
execute store result score #diff daisukes.plant run difficulty

# Leftovers from a previous activation that were in loaded chunks
function daisukes:modifiers/power_plants/clear

# Start: the ground sprouts around everyone
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/power_plants/intro
