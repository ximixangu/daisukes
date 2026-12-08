# Grows slowly until it starts to inflate (3 ticks before exploding)
scoreboard players set #k daisukes.orb 1350
scoreboard players operation #d daisukes.orb = #left daisukes.orb
scoreboard players remove #d daisukes.orb 3
function daisukes:modifiers/orbital/scale
