# The loaded horde withers away (horde/recede): the zombies, and the mounts still carrying the horde's rider. Those
# that don't carry it anymore were set free earlier (crest/free). Used by activate, deactivate and leftovers
execute as @e[tag=daisukes.zt_mount] unless function daisukes:modifiers/zombie_tsunami/crest/has_rider run function daisukes:modifiers/zombie_tsunami/crest/free
execute as @e[tag=daisukes.zt_mount] at @s run function daisukes:modifiers/zombie_tsunami/horde/recede
execute as @e[tag=daisukes.zt] at @s run function daisukes:modifiers/zombie_tsunami/horde/recede
