# Grasping Roots: now and then roots come out of the ground at the 4 corners of each player's block (all at once).
# If they were already walking (even slowly), they dodge them; if still or sneaking, they're tied by the feet at once.
# Tied, they can't jump or hit, and the further they move the tighter the ropes (and the slower).
# Pulling the tightest one long enough breaks it. An untied teammate can cut them (with an axe, 2 hits each).
#  daisukes.roots: globals, number of the player and of each piece's owner   daisukes.roots_r: which root it is (1-4)   daisukes.roots_l: rope length
#  daisukes.roots_c: axe hits   daisukes.roots_t: animation time   daisukes.roots_p: player phase (0 free, 1 being grabbed, 2 tied)
#  daisukes.roots_n: time tied   daisukes.roots_s: time pulling   daisukes.roots_v: slowness applied   daisukes.roots_z: last tick seen   daisukes.roots_q: how they move now
#  daisukes.roots_mw/ms/mo/mu: cm walking, sprinting, and walking in water (stats; emptied every tick)
scoreboard objectives add daisukes.roots dummy
scoreboard objectives add daisukes.roots_r dummy
scoreboard objectives add daisukes.roots_l dummy
scoreboard objectives add daisukes.roots_c dummy
scoreboard objectives add daisukes.roots_t dummy
scoreboard objectives add daisukes.roots_p dummy
scoreboard objectives add daisukes.roots_n dummy
scoreboard objectives add daisukes.roots_s dummy
scoreboard objectives add daisukes.roots_v dummy
scoreboard objectives add daisukes.roots_z dummy
scoreboard objectives add daisukes.roots_q dummy
scoreboard objectives add daisukes.roots_mw minecraft.custom:minecraft.walk_one_cm
scoreboard objectives add daisukes.roots_ms minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add daisukes.roots_mo minecraft.custom:minecraft.walk_on_water_one_cm
scoreboard objectives add daisukes.roots_mu minecraft.custom:minecraft.walk_under_water_one_cm

# ===== ROOT TOUGHNESS: change this number =====
# How many ticks you must pull the tightest rope for it to break (20 ticks = 1 s). Higher means tougher.
# (30 = 1.5 s per root.) However tough, they let go after 15 s
scoreboard players set #tough daisukes.roots 30

scoreboard players set #time daisukes.roots 0
scoreboard players set #every daisukes.roots 200
scoreboard players set #wait daisukes.roots 160
scoreboard players set #ids daisukes.roots 0
scoreboard players set #round daisukes.roots 0
scoreboard players set #bound daisukes.roots 0
scoreboard players set #2 daisukes.roots 2
scoreboard players set #4 daisukes.roots 4
scoreboard players set #5 daisukes.roots 5

# Intro: roots peeking out of the ground around everyone
execute as @a at @s run function daisukes:modifiers/roots/intro
