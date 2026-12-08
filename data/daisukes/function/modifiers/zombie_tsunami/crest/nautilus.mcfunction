# Com al jugador de l'onada, on surt el genet (aigua): un nautil zombi (mount) amb un ofegat a sobre amb un trident,
# com els dels oceans (rider_trident). Si el nautil ja surt amb genet, aquest es el de l'horda
execute summon minecraft:zombie_nautilus run function daisukes:modifiers/zombie_tsunami/crest/mount
execute unless function daisukes:modifiers/zombie_tsunami/crest/new_ridden summon minecraft:drowned run function daisukes:modifiers/zombie_tsunami/crest/rider_trident
function daisukes:modifiers/zombie_tsunami/crest/done
playsound minecraft:entity.zombie_nautilus.ambient hostile @a ~ ~ ~ 2 0.8
