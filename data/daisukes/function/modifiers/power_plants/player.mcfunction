# Com a jugador en supervivencia o aventura, on es (cada tick). Compte enrere fins a la seva propera mata de brots; qui
# acaba d'entrar (o de comencar) no en te i espera #first ticks
execute unless score @s daisukes.plant matches -2147483648.. run scoreboard players operation @s daisukes.plant = #first daisukes.plant
scoreboard players remove @s daisukes.plant 1
execute if score @s daisukes.plant matches ..0 run function daisukes:modifiers/power_plants/patch/try
