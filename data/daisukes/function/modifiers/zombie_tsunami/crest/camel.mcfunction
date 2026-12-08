# Com al jugador de l'onada, on surt el genet (desert): un camell husk (mount) amb un husk a sobre amb una llanca de
# ferro (rider_spear). Si el camell ja surt amb genets, aquests son els de l'horda
execute summon minecraft:camel_husk run function daisukes:modifiers/zombie_tsunami/crest/mount
execute unless function daisukes:modifiers/zombie_tsunami/crest/new_ridden summon minecraft:husk run function daisukes:modifiers/zombie_tsunami/crest/rider_spear
function daisukes:modifiers/zombie_tsunami/crest/done
playsound minecraft:entity.camel_husk.ambient hostile @a ~ ~ ~ 2 0.8
