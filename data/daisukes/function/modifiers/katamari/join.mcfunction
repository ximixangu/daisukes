# As a player with no size yet (the modifier just started or they just joined): normal size. If they already have mass
# (killed a big mob before the first tick), it stays. Their second (second) falls on a different clock tick than the
# others' (in steps of 7), so they don't all count at once
scoreboard players operation @s daisukes.km_ph = #ph daisukes.km
scoreboard players add #ph daisukes.km 7
scoreboard players operation #ph daisukes.km %= #20 daisukes.km
scoreboard players set @s daisukes.km_s 100
scoreboard players add @s daisukes.km_mass 0
scoreboard players set @s daisukes.km_cd 0
function daisukes:modifiers/katamari/size
