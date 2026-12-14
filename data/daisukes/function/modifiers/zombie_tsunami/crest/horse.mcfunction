# As the wave's player, where the rider comes out: a zombie horse (mount) with a zombie on top holding an iron spear,
# like the ones that spawn on the plains at night (rider_spear). If the horse already comes out with a rider, that
# rider is the horde's
execute summon minecraft:zombie_horse run function daisukes:modifiers/zombie_tsunami/crest/mount
execute unless function daisukes:modifiers/zombie_tsunami/crest/new_ridden summon minecraft:zombie run function daisukes:modifiers/zombie_tsunami/crest/rider_spear
function daisukes:modifiers/zombie_tsunami/crest/done
playsound minecraft:entity.zombie_horse.angry hostile @a ~ ~ ~ 2 0.8
