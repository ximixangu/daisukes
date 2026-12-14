# Team only so mobs near players glow green
team add daisukes.contagion
team modify daisukes.contagion color green
# Each player's exposure (player), the wither level they have and their deaths, which reset it to zero
scoreboard objectives add daisukes.contagion dummy
scoreboard objectives add daisukes.contagion_w dummy
scoreboard objectives add daisukes.contagion_d deathCount
scoreboard players set #200 daisukes.contagion 200
