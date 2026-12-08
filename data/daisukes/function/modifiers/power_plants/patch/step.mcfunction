# Com a jugador, a un punt del raig. Avanca d'un bloc en un bloc mentre no hi hagi res al davant, fins a #d blocs
execute unless block ^ ^ ^1 #daisukes:power_plants/open run return run function daisukes:modifiers/power_plants/patch/end
scoreboard players add #steps daisukes.plant 1
execute if score #steps daisukes.plant >= #d daisukes.plant positioned ^ ^ ^1 run return run function daisukes:modifiers/power_plants/patch/end
execute positioned ^ ^ ^1 run function daisukes:modifiers/power_plants/patch/step
