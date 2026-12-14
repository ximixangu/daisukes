# Drifting. Each player, when their countdown runs out (daisukes.drifting, in ticks), suddenly looks straight up or
# straight down (drift), and a new one starts, between #min and #max seconds at random (wait). Only the head turns:
# rotate doesn't move the player or take away their speed, and with ~ they keep the horizontal direction they had
scoreboard objectives add daisukes.drifting dummy

# ================================ SETTINGS ================================
# Seconds from one to the next: at random, between #min and #max (each player has their own)
scoreboard players set #min daisukes.drifting 3
scoreboard players set #max daisukes.drifting 10
# ==========================================================================

execute if score #min daisukes.drifting matches ..0 run scoreboard players set #min daisukes.drifting 1
execute if score #min daisukes.drifting matches 3601.. run scoreboard players set #min daisukes.drifting 3600
execute if score #max daisukes.drifting matches 3601.. run scoreboard players set #max daisukes.drifting 3600
execute if score #max daisukes.drifting < #min daisukes.drifting run scoreboard players operation #max daisukes.drifting = #min daisukes.drifting

# In ticks: the minimum (#min_t) and how many values there are up to the maximum (#span)
scoreboard players set #20 daisukes.drifting 20
scoreboard players operation #min_t daisukes.drifting = #min daisukes.drifting
scoreboard players operation #min_t daisukes.drifting *= #20 daisukes.drifting
scoreboard players operation #span daisukes.drifting = #max daisukes.drifting
scoreboard players operation #span daisukes.drifting -= #min daisukes.drifting
scoreboard players operation #span daisukes.drifting *= #20 daisukes.drifting
scoreboard players add #span daisukes.drifting 1
