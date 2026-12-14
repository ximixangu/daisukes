# As the wave's player, where the rider comes out (desert): a camel husk (mount) with a husk on top holding an iron
# spear (rider_spear). If the camel already comes out with riders, those are the horde's
execute summon minecraft:camel_husk run function daisukes:modifiers/zombie_tsunami/crest/mount
execute unless function daisukes:modifiers/zombie_tsunami/crest/new_ridden summon minecraft:husk run function daisukes:modifiers/zombie_tsunami/crest/rider_spear
function daisukes:modifiers/zombie_tsunami/crest/done
playsound minecraft:entity.camel_husk.ambient hostile @a ~ ~ ~ 2 0.8
