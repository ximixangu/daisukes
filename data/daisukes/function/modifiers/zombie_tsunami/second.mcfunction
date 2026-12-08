# Cada segon (tick). Qui ja no es un zombi deixa l'horda: un zombi vilata que han curat (ara es un vilata) o algun
# genet que no era zombi. Els zombis nous tenen #grace segons per trobar-te sols. Passat aquest temps, els de l'horda
# que no persegueixen ningu se'ls fa saber on es el jugador mes proper (horde/hunt). Els que s'han convertit (un zombi
# que s'ofega, per exemple) ja no tenen gracia: tambe
scoreboard players set #t daisukes.zt 0
tag @e[tag=daisukes.zt,type=!#minecraft:zombies] remove daisukes.zt
execute as @e[tag=daisukes.zt] unless entity @s[scores={daisukes.zt_g=1..}] at @s run function daisukes:modifiers/zombie_tsunami/horde/hunt
scoreboard players remove @e[tag=daisukes.zt,scores={daisukes.zt_g=1..}] daisukes.zt_g 1

# Muntures que s'han quedat sense el genet de l'horda: lliures (es poden domesticar, com sempre)
execute as @e[tag=daisukes.zt_mount] unless function daisukes:modifiers/zombie_tsunami/crest/has_rider run function daisukes:modifiers/zombie_tsunami/crest/free
