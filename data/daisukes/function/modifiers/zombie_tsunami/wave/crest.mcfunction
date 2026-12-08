# Com al jugador de l'onada (Overworld, onada amb front, a partir de l'onada #crest_from): si encara hi cap algu a
# l'horda, amb un #crest_chance % de probabilitat arriba un genet al capdavant, al mig del front (crest_try): un zombi
# amb una llanca de ferro sobre un cavall zombi, al desert un husk sobre un camell husk, i a l'aigua un ofegat amb un
# trident sobre un nautil zombi. Com els que surten de normal
execute unless score #spawned daisukes.zt < #room daisukes.zt run return 0
execute store result score #r daisukes.zt run random value 1..100
execute if score #r daisukes.zt > #crest_chance daisukes.zt run return 0
scoreboard players set #ok daisukes.zt 0
scoreboard players set #tries daisukes.zt 4
function daisukes:modifiers/zombie_tsunami/wave/crest_try
