# As a new marker, at the player's feet: where it is (whole blocks), then removed
execute store result score #px daisukes.we run data get entity @s Pos[0]
execute store result score #py daisukes.we run data get entity @s Pos[1]
execute store result score #pz daisukes.we run data get entity @s Pos[2]
kill @s
