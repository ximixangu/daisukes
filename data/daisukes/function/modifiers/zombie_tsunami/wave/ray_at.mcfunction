# Macro: {ray, rd}, una direccio i una distancia. Com a jugador: al llarg d'aquella direccio, des de rd blocs i cada
# vegada 2 mes a prop, 5 punts (ray_step). A 10 blocs o menys d'un jugador no en surt cap (spot/land)
scoreboard players set #rs daisukes.zt 5
$execute rotated $(ray) 0 positioned ^ ^ ^$(rd) run function daisukes:modifiers/zombie_tsunami/wave/ray_step
