# Com a jugador, en un punt del passadis (mirant en la seva direccio). Si ja es a 10 blocs o menys d'algun jugador,
# prou: aqui no en pot sortir cap. Si no, hi ha lloc en aquella columna, poc amunt o avall de l'alcada del jugador?
# (spot/scan, de 3 per sobre a 3 per sota). Si no, 2 blocs mes a prop, fins a #rs punts
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..10] run return 0
execute align xyz positioned ~0.5 ~3 ~0.5 run function daisukes:modifiers/zombie_tsunami/spot/scan_short
execute if score #ok daisukes.zt matches 1 run return 1
scoreboard players remove #rs daisukes.zt 1
execute if score #rs daisukes.zt matches 1.. positioned ^ ^ ^-2 run function daisukes:modifiers/zombie_tsunami/wave/ray_step
