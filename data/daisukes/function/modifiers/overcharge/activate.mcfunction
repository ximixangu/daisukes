# Overcharge. Mobs within 32 blocks of a player (at most #max_mobs) make up the network: tag oc_mob and id in oc_id.
# Each one makes up to 3 beams to the nearest ones (oc_l1-3: id of the mob at the other end; oc_a1-3: ticks since it
# formed; the first second it charges and does no damage). Beams go from center to center.
# Mobs that can't be ridden carry a marker on top (oc_rider) that tells when they die; rideable ones, a shadow following
# them (oc_shadow). Each death leaves an oc_pulse marker that makes the pulse.
#  oc: global values (#...) and, on pulses, ticks since the death
scoreboard objectives add daisukes.oc dummy
scoreboard objectives add daisukes.oc_id dummy
scoreboard objectives add daisukes.oc_l1 dummy
scoreboard objectives add daisukes.oc_l2 dummy
scoreboard objectives add daisukes.oc_l3 dummy
scoreboard objectives add daisukes.oc_a1 dummy
scoreboard objectives add daisukes.oc_a2 dummy
scoreboard objectives add daisukes.oc_a3 dummy
scoreboard players set #clock daisukes.oc 0
scoreboard players set #2 daisukes.oc 2
scoreboard players set #4 daisukes.oc 4
scoreboard players set #10 daisukes.oc 10
scoreboard players set #40 daisukes.oc 40

# =====================================================================
#  SETTINGS (apply from the next time the modifier comes up)
# =====================================================================
# Max distance between two mobs to connect (blocks, 1-30)
scoreboard players set #range daisukes.oc 24
# Beams each mob makes, to the nearest ones (0-3; with 0 there's no network, only pulses)
scoreboard players set #links daisukes.oc 4
# Damage when touching a beam (4 = 2 hearts) and ticks a new beam takes to do damage (20 = 1 s)
scoreboard players set #beam_damage daisukes.oc 6
scoreboard players set #beam_charge daisukes.oc 20
# Pulse when a mob dies: ticks from the death to the discharge (14 = 0.7 s; at least 6), radius in tenths of a block
# (35 = 3.5 blocks) and damage (6 = 3 hearts)
scoreboard players set #pulse_delay daisukes.oc 15
scoreboard players set #pulse_radius daisukes.oc 50
scoreboard players set #pulse_damage daisukes.oc 6
# Details (1 yes, 0 no): connected creepers get charged; a lightning rod within 3 blocks takes the pulse; water conducts
# (whoever is in it gets the pulse even without touching the ground)
scoreboard players set #creepers daisukes.oc 1
scoreboard players set #rods daisukes.oc 1
scoreboard players set #water daisukes.oc 1
# Performance: at most this many mobs in the network at once (1-100; the closest to players, within 32 blocks).
# The ones that don't fit make no beams or pulses
scoreboard players set #max_mobs daisukes.oc 40
# =====================================================================

# Limits, and what follows from them: half-block steps a beam may have to form (#range) and to hold (2 blocks more, so
# it doesn't flicker), and the values the macros use
execute if score #range daisukes.oc matches ..0 run scoreboard players set #range daisukes.oc 1
execute if score #range daisukes.oc matches 31.. run scoreboard players set #range daisukes.oc 30
execute if score #links daisukes.oc matches ..-1 run scoreboard players set #links daisukes.oc 0
execute if score #links daisukes.oc matches 4.. run scoreboard players set #links daisukes.oc 3
execute if score #pulse_delay daisukes.oc matches ..5 run scoreboard players set #pulse_delay daisukes.oc 6
execute if score #pulse_radius daisukes.oc matches ..9 run scoreboard players set #pulse_radius daisukes.oc 10
execute if score #pulse_radius daisukes.oc matches 81.. run scoreboard players set #pulse_radius daisukes.oc 80
execute if score #max_mobs daisukes.oc matches ..0 run scoreboard players set #max_mobs daisukes.oc 1
execute if score #max_mobs daisukes.oc matches 101.. run scoreboard players set #max_mobs daisukes.oc 100
scoreboard players operation #form_steps daisukes.oc = #range daisukes.oc
scoreboard players operation #form_steps daisukes.oc *= #2 daisukes.oc
scoreboard players operation #keep_steps daisukes.oc = #form_steps daisukes.oc
scoreboard players add #keep_steps daisukes.oc 4
execute store result storage daisukes:overcharge config.beam_damage int 1 run scoreboard players get #beam_damage daisukes.oc
execute store result storage daisukes:overcharge config.pulse_damage int 1 run scoreboard players get #pulse_damage daisukes.oc
execute store result storage daisukes:overcharge config.r double 0.1 run scoreboard players get #pulse_radius daisukes.oc
execute store result storage daisukes:overcharge config.rh double 0.04 run scoreboard players get #pulse_radius daisukes.oc
execute store result storage daisukes:overcharge config.ring1.r double 0.034 run scoreboard players get #pulse_radius daisukes.oc
execute store result storage daisukes:overcharge config.ring2.r double 0.067 run scoreboard players get #pulse_radius daisukes.oc
execute store result storage daisukes:overcharge config.ring3.r double 0.1 run scoreboard players get #pulse_radius daisukes.oc

# Leftovers from an earlier activation
function daisukes:modifiers/overcharge/clear

# Intro: sparks and distant thunder around every player
execute at @e[type=minecraft:player,gamemode=!spectator] run particle minecraft:electric_spark ~ ~1 ~ 1.5 0.8 1.5 0.1 40 force
execute as @a at @s run playsound minecraft:entity.lightning_bolt.thunder hostile @s ~ ~ ~ 0.5 1.6
