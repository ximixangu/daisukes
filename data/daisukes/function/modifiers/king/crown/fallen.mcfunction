# As a crown just left without a King (dead or vanished): the interregnum starts, its court is defenseless and the
# death knell plays (bell and "wah wah wah waaah")
tag @s remove daisukes.king_reign
tag @s remove daisukes.king_creeper
tag @s remove daisukes.king_silverfish
tag @s remove daisukes.king_creaking
scoreboard players operation @s daisukes.king = #interregnum daisukes.king
function daisukes:modifiers/king/court/shatter

playsound minecraft:block.bell.use master @a[distance=..64] ~ ~ ~ 2 0.7
tag @s remove daisukes.king_fanfare
tag @s add daisukes.king_dirge
scoreboard players set @s daisukes.king_fx 34
