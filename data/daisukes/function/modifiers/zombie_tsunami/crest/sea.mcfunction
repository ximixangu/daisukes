# Com al jugador de l'onada, on hi cap el genet, sota l'aigua. Nomes si el jugador tambe es a l'aigua (o en barca): el
# nautil no surt de l'aigua, i des d'un llac no arribaria a ningu. A 12 blocs o menys d'algun jugador, tampoc. Un
# ofegat sobre un nautil zombi (nautilus)
execute unless function daisukes:modifiers/zombie_tsunami/crest/at_sea run return 0
execute if entity @e[type=minecraft:player,gamemode=!spectator,distance=..12] run return 0
scoreboard players set #ok daisukes.zt 1
scoreboard players add #spawned daisukes.zt 1
function daisukes:modifiers/zombie_tsunami/crest/nautilus
