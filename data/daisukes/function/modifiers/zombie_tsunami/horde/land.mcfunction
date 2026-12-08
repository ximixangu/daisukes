# Com a jugador, al lloc de terra on surt un de l'onada: quin, com surten de normal en aquell lloc. Al Nether, porquins
# zombificats. Al desert (#kind 3), husks (80 %), zombis (19 %) i algun zombi vilata. A la resta, zombis (95 %) i
# zombis vilatans. Cadascun amb el que porti de normal (armadura, armes, llances, petits, genets de gallina...)
execute if dimension minecraft:the_nether run return run execute summon minecraft:zombified_piglin run function daisukes:modifiers/zombie_tsunami/horde/join_piglin
execute store result score #r daisukes.zt run random value 1..100
execute if score #kind daisukes.zt matches 3 if score #r daisukes.zt matches ..80 run return run execute summon minecraft:husk run function daisukes:modifiers/zombie_tsunami/horde/join
execute if score #kind daisukes.zt matches 3 if score #r daisukes.zt matches ..99 run return run execute summon minecraft:zombie run function daisukes:modifiers/zombie_tsunami/horde/join
execute if score #r daisukes.zt matches ..95 run return run execute summon minecraft:zombie run function daisukes:modifiers/zombie_tsunami/horde/join
execute summon minecraft:zombie_villager run function daisukes:modifiers/zombie_tsunami/horde/join
