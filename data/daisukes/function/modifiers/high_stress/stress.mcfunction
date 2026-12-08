# For 5 s max health drops to half a heart (x0.005): the next hit kills.
# It's an attribute modifier (not "base set"): on death they respawn with normal health
attribute @s minecraft:max_health modifier add daisukes:high_stress -0.995 add_multiplied_total
scoreboard players set @s daisukes.high_stress 100

# First-hit warning: a racing heartbeat (heard by those nearby), health "going out" and hearts flying off
playsound minecraft:entity.warden.heartbeat master @a ~ ~ ~ 1.5 1.3
playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 0.6 1.6
particle minecraft:heart ~ ~1.3 ~ 0.4 0.4 0.4 0 10
