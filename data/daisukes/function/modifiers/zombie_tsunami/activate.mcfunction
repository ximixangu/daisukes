# Zombie Tsunami. A storm the whole time (so zombies don't burn by day) and the horde reaches each player in waves
# (wave/): first the groans are heard from the side it will come from, then a door slam, and 3 s later it comes out of
# there, some 20 blocks away (in tunnels and mines, along the corridor), and heads straight for them. Each wave is
# bigger than the last, up to a maximum, and there's one every 18-22 s. They're the zombies of each place, as they
# spawn normally (with whatever they carry): husks in the desert, drowned in water, angry zombified piglins in the
# Nether. From the third wave on, now and then, with a rider at the front (crest/).
# Horde members (tag daisukes.zt) run faster, see you from farther away and break wooden doors (on hard). If they
# don't know where you are, the nearest player "touches" them and they know, and so does everyone around them
# (horde/hunt). When it ends, they wither away (clear)
#
#  daisukes.zt: clock and global values (#...), and each player's countdown to their wave
#  daisukes.zt_n: waves each player has had | daisukes.zt_dir: where their next one will come from (degrees; -1,
#  from all around; -2, it won't come)
#  daisukes.zt_v: voice of the groans (1 zombie, 2 drowned, 3 husk, 4 zombified piglin) | daisukes.zt_g: grace (s)
scoreboard objectives add daisukes.zt dummy
scoreboard objectives add daisukes.zt_n dummy
scoreboard objectives add daisukes.zt_dir dummy
scoreboard objectives add daisukes.zt_v dummy
scoreboard objectives add daisukes.zt_g dummy

# ================================ SETTINGS ================================
# First wave: ticks from activation until it arrives (70 = 3.5 s)
scoreboard players set #first daisukes.zt 70
# Between waves: ticks at random between #gap_min and #gap_max (360-440 = 18-22 s)
scoreboard players set #gap_min daisukes.zt 360
scoreboard players set #gap_max daisukes.zt 440
# Warning: ticks before each wave when the groans start (60 = 3 s) and when the door slams (25)
scoreboard players set #warn daisukes.zt 60
scoreboard players set #bang daisukes.zt 25
# Waves in the Overworld and the End: how many zombies the first one brings, how many more each wave, and the max
scoreboard players set #size daisukes.zt 3
scoreboard players set #grow daisukes.zt 1
scoreboard players set #size_max daisukes.zt 8
# Horde: wave zombies within 48 blocks of a player, at most. A new wave only fills up what's missing
scoreboard players set #horde_max daisukes.zt 12
# Smaller in the Nether: angry zombified piglins already call the ones around them
scoreboard players set #n_size daisukes.zt 2
scoreboard players set #n_grow daisukes.zt 1
scoreboard players set #n_size_max daisukes.zt 5
scoreboard players set #n_horde_max daisukes.zt 8
# Rider at the front (Overworld only): from which wave, and with what chance (%). 0: never
scoreboard players set #crest_from daisukes.zt 3
scoreboard players set #crest_chance daisukes.zt 35
# Seconds new zombies have to find you on their own, before the nearest player "touches" them (horde/hunt)
scoreboard players set #grace daisukes.zt 3
# Extra speed for adults (babies already run fast enough): 0.4 = 40 %, they run faster than you walk and slower than
# you sprint. Zombified piglins, which are already a bit faster when angry: 0.15. Range to see you: +13 blocks (from
# 35 to 48; not zombified piglins, which call the ones around them as far as they can see)
data modify storage daisukes:zombie_tsunami cfg set value {speed: 0.4, piglin_speed: 0.15, follow: 13}
# ==========================================================================

# Values that make no sense: the groans must be able to sound before each wave
execute if score #warn daisukes.zt matches ..1 run scoreboard players set #warn daisukes.zt 2
execute if score #bang daisukes.zt matches ..0 run scoreboard players set #bang daisukes.zt 1
execute if score #bang daisukes.zt >= #warn daisukes.zt run scoreboard players operation #bang daisukes.zt = #warn daisukes.zt
execute if score #bang daisukes.zt >= #warn daisukes.zt run scoreboard players remove #bang daisukes.zt 1
execute if score #first daisukes.zt <= #warn daisukes.zt run scoreboard players operation #first daisukes.zt = #warn daisukes.zt
execute if score #first daisukes.zt <= #warn daisukes.zt run scoreboard players add #first daisukes.zt 1
execute if score #gap_min daisukes.zt <= #warn daisukes.zt run scoreboard players operation #gap_min daisukes.zt = #warn daisukes.zt
execute if score #gap_min daisukes.zt <= #warn daisukes.zt run scoreboard players add #gap_min daisukes.zt 1
execute if score #gap_max daisukes.zt < #gap_min daisukes.zt run scoreboard players operation #gap_max daisukes.zt = #gap_min daisukes.zt
execute if score #size daisukes.zt matches ..0 run scoreboard players set #size daisukes.zt 1
execute if score #n_size daisukes.zt matches ..0 run scoreboard players set #n_size daisukes.zt 1
execute if score #grow daisukes.zt matches ..-1 run scoreboard players set #grow daisukes.zt 0
execute if score #n_grow daisukes.zt matches ..-1 run scoreboard players set #n_grow daisukes.zt 0
execute if score #size_max daisukes.zt < #size daisukes.zt run scoreboard players operation #size_max daisukes.zt = #size daisukes.zt
execute if score #n_size_max daisukes.zt < #n_size daisukes.zt run scoreboard players operation #n_size_max daisukes.zt = #n_size daisukes.zt

# Derived: width of the random gap between waves, wave (counting from 0) from which a rider can come, 45 and 360
scoreboard players operation #gap_span daisukes.zt = #gap_max daisukes.zt
scoreboard players operation #gap_span daisukes.zt -= #gap_min daisukes.zt
scoreboard players add #gap_span daisukes.zt 1
scoreboard players operation #crest_n daisukes.zt = #crest_from daisukes.zt
scoreboard players remove #crest_n daisukes.zt 1
scoreboard players set #45 daisukes.zt 45
scoreboard players set #360 daisukes.zt 360
scoreboard players set #t daisukes.zt 0

# A storm the whole time: by day, Overworld zombies don't burn
function daisukes:util/in_worlds {cmd: "weather thunder"}
function daisukes:util/in_worlds {cmd: "gamerule advance_weather false"}

# Everyone's first wave (whoever joins later gets it when they join: player)
execute as @a run function daisukes:modifiers/zombie_tsunami/wave/start

# Leftovers from a previous activation that were in loaded chunks
function daisukes:modifiers/zombie_tsunami/clear
