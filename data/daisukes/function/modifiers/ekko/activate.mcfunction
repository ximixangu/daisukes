# Each player has a number (ek_id) and their echo the same. Where they were, in which dimension and with how much
# health is kept in daisukes:ekko echoes, not on the echo: the echo is only visual and may sit in an unloaded chunk
scoreboard objectives add daisukes.ek dummy
scoreboard objectives add daisukes.ek_id dummy
scoreboard objectives add daisukes.ek_t dummy
scoreboard objectives add daisukes.ek_cd dummy
scoreboard objectives add daisukes.ek_hp dummy
scoreboard objectives add daisukes.ek_gr dummy
scoreboard objectives add daisukes.ek_dead deathCount
scoreboard objectives add daisukes.ek_left minecraft.custom:minecraft.leave_game
team add daisukes.ekko

# ================================ SETTINGS ================================
# Seconds from leaving the echo until you go back to it
scoreboard players set #delay daisukes.ek 5
# 1: on return you get the health you had then (gaining or losing). 0: only moves you
scoreboard players set #health daisukes.ek 1
# How many of the last seconds tick, one per second (only you hear it). 0: none
scoreboard players set #ticks daisukes.ek 3
# Seconds to wait after returning before leaving another echo. 0: no wait
scoreboard players set #cooldown daisukes.ek 0
# 1: a thread of blue dots ties you to your echo. 0: no thread
scoreboard players set #tether daisukes.ek 1
# Silhouette color: blue, aqua, dark_aqua, dark_blue, light_purple, white... (the particles are in echo/thread,
# echo/make, echo/vanish, rewind and back: dust 0.33,0.33,1.0)
team modify daisukes.ekko color blue
# ==========================================================================

execute if score #delay daisukes.ek matches ..0 run scoreboard players set #delay daisukes.ek 1
execute if score #delay daisukes.ek matches 61.. run scoreboard players set #delay daisukes.ek 60
execute if score #ticks daisukes.ek matches ..-1 run scoreboard players set #ticks daisukes.ek 0
execute if score #ticks daisukes.ek > #delay daisukes.ek run scoreboard players operation #ticks daisukes.ek = #delay daisukes.ek
execute if score #cooldown daisukes.ek matches ..-1 run scoreboard players set #cooldown daisukes.ek 0
execute if score #cooldown daisukes.ek matches 61.. run scoreboard players set #cooldown daisukes.ek 60

scoreboard players set #2 daisukes.ek 2
scoreboard players set #4 daisukes.ek 4
scoreboard players set #20 daisukes.ek 20
scoreboard players set #30 daisukes.ek 30
scoreboard players set #100 daisukes.ek 100
scoreboard players operation #delay_t daisukes.ek = #delay daisukes.ek
scoreboard players operation #delay_t daisukes.ek *= #20 daisukes.ek
scoreboard players operation #ticks_t daisukes.ek = #ticks daisukes.ek
scoreboard players operation #ticks_t daisukes.ek *= #20 daisukes.ek
scoreboard players operation #cooldown_t daisukes.ek = #cooldown daisukes.ek
scoreboard players operation #cooldown_t daisukes.ek *= #20 daisukes.ek
scoreboard players set #next daisukes.ek 0
scoreboard players set #clock daisukes.ek 0

# The silhouette doesn't push or get pushed, and shows no name
team modify daisukes.ekko collisionRule never
team modify daisukes.ekko nametagVisibility never
data modify storage daisukes:ekko echoes set value []

execute as @e[type=minecraft:player] at @s run function daisukes:modifiers/ekko/intro
