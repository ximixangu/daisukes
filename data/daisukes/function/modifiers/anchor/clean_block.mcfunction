function daisukes:modifiers/anchor/clean_slots
# A double chest: the other half
execute if block ~ ~ ~ #daisukes:anchor/chests positioned ~1 ~ ~ if block ~ ~ ~ #daisukes:anchor/chests run function daisukes:modifiers/anchor/clean_slots
execute if block ~ ~ ~ #daisukes:anchor/chests positioned ~-1 ~ ~ if block ~ ~ ~ #daisukes:anchor/chests run function daisukes:modifiers/anchor/clean_slots
execute if block ~ ~ ~ #daisukes:anchor/chests positioned ~ ~ ~1 if block ~ ~ ~ #daisukes:anchor/chests run function daisukes:modifiers/anchor/clean_slots
execute if block ~ ~ ~ #daisukes:anchor/chests positioned ~ ~ ~-1 if block ~ ~ ~ #daisukes:anchor/chests run function daisukes:modifiers/anchor/clean_slots
