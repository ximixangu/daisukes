# Pointer: a marker at the end of each beam (the center of the mob at the other end). There must be exactly one
execute store result score #pointers daisukes.oc if entity @e[type=minecraft:marker,tag=daisukes.oc_pointer]
execute if score #pointers daisukes.oc matches 2.. run kill @e[type=minecraft:marker,tag=daisukes.oc_pointer]
execute unless entity @e[type=minecraft:marker,tag=daisukes.oc_pointer] as @a[limit=1] at @s summon minecraft:marker run tag @s add daisukes.oc_pointer

# Network tags without an id (a converted mob, or leftovers from an earlier activation in an unloaded chunk): removed.
# If it's near, it rejoins right away with a new id
execute as @e[tag=daisukes.oc_mob,predicate=!daisukes:overcharge/tracked] run function daisukes:modifiers/overcharge/untrack

# New mobs within 32 blocks of a player join the network (at most #max_mobs; 8 per player and tick).
# Any mob: no items, arrows, vehicles, displays... (#daisukes:non_mob) nor the Ender Dragon
execute store result score #count daisukes.oc if entity @e[tag=daisukes.oc_mob]
execute if score #count daisukes.oc < #max_mobs daisukes.oc at @e[type=minecraft:player,gamemode=!spectator] as @e[distance=..32,type=!minecraft:player,type=!#daisukes:non_mob,type=!minecraft:ender_dragon,predicate=!daisukes:overcharge/tracked,sort=nearest,limit=8] run function daisukes:modifiers/overcharge/track

# Deaths. Marker on top: if its mob can't be selected anymore, it's dying. Rideable ones: the shadow follows its mob,
# and the one that didn't find it checks whether it died
execute as @e[type=minecraft:marker,tag=daisukes.oc_rider] on vehicle if entity @s[tag=daisukes.oc_mob] at @s unless entity @e[tag=daisukes.oc_mob,distance=..0.001] run function daisukes:modifiers/overcharge/death
execute as @e[tag=daisukes.oc_ride] at @s run function daisukes:modifiers/overcharge/shadow/follow
execute as @e[type=minecraft:marker,tag=daisukes.oc_shadow,tag=!daisukes.oc_seen] at @s run function daisukes:modifiers/overcharge/shadow/lost
tag @e[type=minecraft:marker,tag=daisukes.oc_seen] remove daisukes.oc_seen

# Beams: each mob checks its own every other tick (odd ids on odd ticks)
scoreboard players operation #odd daisukes.oc = #clock daisukes.oc
scoreboard players operation #odd daisukes.oc %= #2 daisukes.oc
execute if score #odd daisukes.oc matches 1 as @e[tag=daisukes.oc_mob,tag=daisukes.oc_odd] at @s run function daisukes:modifiers/overcharge/link/tick
execute if score #odd daisukes.oc matches 0 as @e[tag=daisukes.oc_mob,tag=!daisukes.oc_odd] at @s run function daisukes:modifiers/overcharge/link/tick

# Pulses of mobs that died
execute as @e[type=minecraft:marker,tag=daisukes.oc_pulse] at @s run function daisukes:modifiers/overcharge/pulse/tick

tag @a remove daisukes.oc_zapped
# The pointer goes back to a player (so it's always in a loaded chunk)
execute as @a[limit=1] at @s run tp @e[type=minecraft:marker,tag=daisukes.oc_pointer] ~ ~ ~
scoreboard players add #clock daisukes.oc 1
execute if score #clock daisukes.oc matches 40.. run function daisukes:modifiers/overcharge/tidy
