# Soul Escape. Every mob within 96 blocks of a player carries a marker on top (as a passenger). When a player kills one
# (advancement soul_escape/kill), the marker tells where the body is and 1 to 3 souls come out (soul/birth).
#  soul: global values (#...) and, on each soul, ticks spent in its phase
#  soul_id: id of each player and, on each soul, the id of the player who killed the mob (the one it chases)
# Soul phases (tags): soul_launch (shoots out of the body), soul_hunt (circles the player),
# soul_strike (backs off 0.6 s as a warning and dives at them)
scoreboard objectives add daisukes.soul dummy
scoreboard objectives add daisukes.soul_id dummy
scoreboard players set #clock daisukes.soul 0
scoreboard players set #2 daisukes.soul 2
scoreboard players set #4 daisukes.soul 4
scoreboard players set #12 daisukes.soul 12
scoreboard players set #24 daisukes.soul 24
# Already activated (tick checks it: if the pack is updated mid-game with the modifier active, this is missing)
data modify storage daisukes:soul ready set value true

# =====================================================================
#  SETTINGS
# =====================================================================
# At most this many souls chase each player; extra ones fly off to the sky doing nothing
scoreboard players set #cap daisukes.soul 6
# How many souls come out of each mob: chance (%) of 1, 2 or 3 (0 or more). If they don't add up to 100 they count in
# proportion (2, 1 and 1 = 50%, 25% and 25%). In game: /scoreboard players set #chance2 daisukes.soul 50
scoreboard players set #chance1 daisukes.soul 60
scoreboard players set #chance2 daisukes.soul 20
scoreboard players set #chance3 daisukes.soul 10
# Blast damage: soul/burst. Speeds and distances: soul/launch (leaving the body), soul/hunt (circling)
# and soul/strike (warning and attack)
# =====================================================================

# Leftovers from an earlier activation (and the scoreboard the old version used)
function daisukes:modifiers/soul_escape/clear
scoreboard objectives remove daisukes.soul_escape

# Intro: a murmur of souls around every player
execute at @e[type=minecraft:player,gamemode=!spectator] run particle minecraft:soul ~ ~1 ~ 1.2 0.6 1.2 0.02 16 force
execute as @a at @s run playsound minecraft:particle.soul_escape hostile @s ~ ~ ~ 1 0.7
