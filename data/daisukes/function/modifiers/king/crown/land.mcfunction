# As a crown reaching its destination (king_dest)
execute if entity @s[tag=daisukes.king_to_wearer] run return run function daisukes:modifiers/king/crown/wear

# Gets on top. If it can't (can't ride it, or it went to another world), this one will never be King
execute store success score #ok daisukes.king run ride @s mount @e[tag=daisukes.king_dest,limit=1]
execute if score #ok daisukes.king matches 0 run return run function daisukes:modifiers/king/crown/refused
function daisukes:modifiers/king/crown/crowned
