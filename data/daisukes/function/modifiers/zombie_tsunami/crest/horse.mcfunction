# Com al jugador de l'onada, on surt el genet: un cavall zombi (mount) amb un zombi a sobre amb una llanca de ferro,
# com els que surten de nit a les planes (rider_spear). Si el cavall ja surt amb genet, aquest es el de l'horda
execute summon minecraft:zombie_horse run function daisukes:modifiers/zombie_tsunami/crest/mount
execute unless function daisukes:modifiers/zombie_tsunami/crest/new_ridden summon minecraft:zombie run function daisukes:modifiers/zombie_tsunami/crest/rider_spear
function daisukes:modifiers/zombie_tsunami/crest/done
playsound minecraft:entity.zombie_horse.angry hostile @a ~ ~ ~ 2 0.8
