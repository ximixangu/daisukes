# Com a zombi de l'horda sense gracia, on es (second): si ja persegueix algu (has_target), res. Si no, el jugador viu
# mes proper, en supervivencia o aventura i a 48 blocs com a molt, li fa una esgarrapada de no res (0,01) i el zombi
# ja sap on es, encara que no el vegi. Com quan pegues a un zombi, els del voltant que no perseguien ningu tambe ho
# saben: per aixo es mira aqui dins, d'un en un, i no abans per a tots (amb un de tocat n'hi ha prou per a la colla).
# Qui porta un cap de zombi no el troben aixi: nomes si el veuen, i de mes a prop, com sempre. Els monstres protegits
# pel Rei (The King) tampoc: el cop sonaria contra la seva armadura
execute if function daisukes:modifiers/zombie_tsunami/horde/has_target run return 0
execute if entity @s[scores={daisukes.king_sub=1..}] run return 0
damage @s 0.01 minecraft:generic by @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator,distance=..48,predicate=!daisukes:zombie_tsunami/disguised,sort=nearest,limit=1]
