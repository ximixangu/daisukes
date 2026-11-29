# Nomes contagien els mobs: no els objectes, fletxes, barques, vagonetes, displays, markers dels altres
# modificadors... (#daisukes:non_mob). Abans, el propi marker de Backwards o anar en barca donaven wither
execute at @e[type=minecraft:player,gamemode=!spectator] as @e[type=!minecraft:player,type=!#daisukes:non_mob,distance=..10] run function daisukes:modifiers/covid/infect

# El contagi va per temps (player). Qui mor torna a comencar de zero
scoreboard players set @a[scores={daisukes.covid_d=1..}] daisukes.covid 0
scoreboard players set @a[scores={daisukes.covid_d=1..}] daisukes.covid_d 0
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/covid/player
