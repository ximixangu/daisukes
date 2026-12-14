# As the wave's player, where the rider comes out (water): a zombie nautilus (mount) with a drowned on top holding a
# trident, like the ocean ones (rider_trident). If the nautilus already comes out with a rider, that rider is the
# horde's
execute summon minecraft:zombie_nautilus run function daisukes:modifiers/zombie_tsunami/crest/mount
execute unless function daisukes:modifiers/zombie_tsunami/crest/new_ridden summon minecraft:drowned run function daisukes:modifiers/zombie_tsunami/crest/rider_trident
function daisukes:modifiers/zombie_tsunami/crest/done
playsound minecraft:entity.zombie_nautilus.ambient hostile @a ~ ~ ~ 2 0.8
