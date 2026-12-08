# Ctrl+Z: whatever you break comes back after 4 s, black and in its shape (twice as hard to break and drops nothing).
# Whatever you place returns to your inventory after 2 s (except usable things).
#  daisukes.earth: global values, number of each player and their cursor, order of black blocks and owner of a placed block
#  daisukes.earth_k: the cursor, if the block it looks at would come back black   daisukes.earth_t: time left   daisukes.earth_v: vault slot
# If black blocks from an earlier time were still disappearing, all of them go at once
execute if data storage daisukes:earth {fading: 1b} run function daisukes:modifiers/living_earth/fade_all
scoreboard objectives add daisukes.earth dummy
scoreboard objectives add daisukes.earth_k dummy
scoreboard objectives add daisukes.earth_t dummy
scoreboard objectives add daisukes.earth_v dummy
scoreboard players set #16 daisukes.earth 16
scoreboard players set #256 daisukes.earth 256
scoreboard players set #slot daisukes.earth 0
scoreboard players set #order daisukes.earth 0
scoreboard players set #next daisukes.earth 0
scoreboard players set #sec daisukes.earth 0
scoreboard players set #holes daisukes.earth 0
# While it lasts, the where advancement can fire (#on)
scoreboard players set #on daisukes.earth 1
advancement revoke @a only daisukes:living_earth/where
advancement revoke @a only daisukes:living_earth/used

# The vault: where each broken block is kept (with its exact state) until it comes back
execute in minecraft:overworld run forceload add 29999008 29999008
data modify storage daisukes:earth vault set value 1b

# Intro: the earth wakes up around everyone
execute as @a at @s run function daisukes:modifiers/living_earth/intro
