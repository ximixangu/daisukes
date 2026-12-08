# Katamari. Each player has a mass (daisukes.km_mass) that grows when they mine blocks, kill mobs or crush things, and a
# size (daisukes.km_s, x100) that follows the volume, like a ball everything sticks to: volume = 1 + mass / #body and
# size = cube root of the volume. It grows in small steps (#step %), only if there's room above the head; if stuck (eyes
# inside a block), it shrinks until it fits, without losing mass. The attributes in config.attributes follow the size.
# On death the katamari falls apart and starts over
scoreboard objectives add daisukes.km dummy
scoreboard objectives add daisukes.km_s dummy
scoreboard objectives add daisukes.km_mass dummy
scoreboard objectives add daisukes.km_next dummy
scoreboard objectives add daisukes.km_need dummy
scoreboard objectives add daisukes.km_hp dummy
scoreboard objectives add daisukes.km_cd dummy
scoreboard objectives add daisukes.km_cm dummy
scoreboard objectives add daisukes.km_vol dummy
scoreboard objectives add daisukes.km_pit dummy
scoreboard objectives add daisukes.km_pop dummy
scoreboard objectives add daisukes.km_ph dummy
scoreboard objectives add daisukes.km_kills minecraft.custom:minecraft.mob_kills
scoreboard objectives add daisukes.km_dead deathCount
scoreboard objectives add daisukes.km_walk minecraft.custom:minecraft.walk_one_cm
scoreboard objectives add daisukes.km_run minecraft.custom:minecraft.sprint_one_cm
function daisukes:modifiers/katamari/mined/add

# ======================= SETTINGS =======================
# Max size, x100 (400 = 4 times bigger; from 100 to 1000)
scoreboard players set #max daisukes.km 400
# Body mass: what it takes to double the volume (more = grows slower). Size 2 = 7 x #body, size 3 = 26 x #body
scoreboard players set #body daisukes.km 20
# How much each growth step adds (% of the current size; from 1 to 25)
scoreboard players set #step daisukes.km 5
# Mass each thing gives
scoreboard players set #mine daisukes.km 2
scoreboard players set #crush daisukes.km 1
scoreboard players set #kill daisukes.km 10
# On top of #kill: big mobs (tag daisukes:katamari/big) and bosses (tag daisukes:katamari/boss)
scoreboard players set #kill_big daisukes.km 30
scoreboard players set #kill_boss daisukes.km 200
# From which size (x100) it crushes plants (tag crush_small) and leaves, cactus, bamboo... (tag crush_big). 0 = never
scoreboard players set #plants daisukes.km 130
scoreboard players set #leaves daisukes.km 200
# Mobs crushed by touching them: those with this much health or less, #mobs x (size - 1). 0 = never
scoreboard players set #mobs daisukes.km 8
# From which size (x100) footsteps and landing thuds are heard. 0 = never
scoreboard players set #steps daisukes.km 150
# 1 = the size is kept on death (0 = starts over)
scoreboard players set #keep daisukes.km 0
# Attributes that follow the size. per: how much they change for each +1 of size, in % (100 = double at size 2, triple
# at size 3...). add_multiplied_total multiplies; add_value adds (for those with base 0: 25 = +0.25 per +1). scale is
# the size itself: don't remove it
data modify storage daisukes:katamari config.attributes set value [{id: "minecraft:scale", op: "add_multiplied_total", per: 100}, {id: "minecraft:block_interaction_range", op: "add_multiplied_total", per: 100}, {id: "minecraft:entity_interaction_range", op: "add_multiplied_total", per: 100}, {id: "minecraft:step_height", op: "add_multiplied_total", per: 100}, {id: "minecraft:safe_fall_distance", op: "add_multiplied_total", per: 100}, {id: "minecraft:movement_speed", op: "add_multiplied_total", per: 30}, {id: "minecraft:jump_strength", op: "add_multiplied_total", per: 40}, {id: "minecraft:gravity", op: "add_multiplied_total", per: 25}, {id: "minecraft:knockback_resistance", op: "add_value", per: 25}, {id: "minecraft:explosion_knockback_resistance", op: "add_value", per: 25}, {id: "minecraft:attack_knockback", op: "add_value", per: 50}]
# ========================================================

execute if score #max daisukes.km matches ..100 run scoreboard players set #max daisukes.km 100
execute if score #max daisukes.km matches 1001.. run scoreboard players set #max daisukes.km 1000
execute if score #body daisukes.km matches ..0 run scoreboard players set #body daisukes.km 1
execute if score #body daisukes.km matches 10001.. run scoreboard players set #body daisukes.km 10000
execute if score #step daisukes.km matches ..0 run scoreboard players set #step daisukes.km 1
execute if score #step daisukes.km matches 26.. run scoreboard players set #step daisukes.km 25

# Constants
scoreboard players set #1 daisukes.km 1
scoreboard players set #2 daisukes.km 2
scoreboard players set #3 daisukes.km 3
scoreboard players set #10 daisukes.km 10
scoreboard players set #15 daisukes.km 15
scoreboard players set #18 daisukes.km 18
scoreboard players set #24 daisukes.km 24
scoreboard players set #45 daisukes.km 45
scoreboard players set #50 daisukes.km 50
scoreboard players set #20 daisukes.km 20
scoreboard players set #100 daisukes.km 100
scoreboard players set #162 daisukes.km 162
# Stride (cm per x1 of size)
scoreboard players set #stride daisukes.km 120
scoreboard players set #clock daisukes.km 0
scoreboard players set #ph daisukes.km 0

execute as @a[tag=daisukes.km_land] run function daisukes:modifiers/katamari/landed
execute as @a at @s run function daisukes:modifiers/katamari/intro
