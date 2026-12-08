# As the King, every second. Without a crown (or from an earlier activation, or a King slime's offspring, which inherits
# the tags but not the crown) it stops being King. Otherwise it keeps glowing
execute unless score @s daisukes.king_id matches 1.. run return run function daisukes:modifiers/king/ruler/uncrown
execute unless predicate daisukes:king/crowned run return run function daisukes:modifiers/king/ruler/uncrown
effect give @s minecraft:glowing 2 0 true
