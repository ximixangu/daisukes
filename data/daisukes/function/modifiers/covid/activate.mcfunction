# Team only so mobs near players glow green
team add daisukes.covid
team modify daisukes.covid color green
# Each player's exposure (player), the wither level they have and their deaths, which reset it to zero
scoreboard objectives add daisukes.covid dummy
scoreboard objectives add daisukes.covid_w dummy
scoreboard objectives add daisukes.covid_d deathCount
scoreboard players set #200 daisukes.covid 200
