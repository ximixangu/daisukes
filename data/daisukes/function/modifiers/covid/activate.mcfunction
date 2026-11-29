# Equip nomes perque els mobs a prop dels jugadors brillin de color verd
team add daisukes.covid
team modify daisukes.covid color green
# L'exposicio de cada jugador (player), el nivell de wither que te posat i les morts, que la tornen a zero
scoreboard objectives add daisukes.covid dummy
scoreboard objectives add daisukes.covid_w dummy
scoreboard objectives add daisukes.covid_d deathCount
scoreboard players set #200 daisukes.covid 200
