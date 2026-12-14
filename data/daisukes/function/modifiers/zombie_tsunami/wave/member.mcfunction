# As the wave's player, where they are: where a zombie comes out. If it's known where the wave comes from, on the
# front: 17-23 blocks away in that direction and up to 12 to either side, 3 tries (front); if there's no room (a
# tunnel), along that direction's corridor (wave/ray_at). If not, on any side 10-18 blocks away, 3 tries (around),
# and if not that either, along the first of the 8 corridors with room (rays). If nowhere, this one doesn't come out
scoreboard players set #ok daisukes.zt 0
scoreboard players set #tries daisukes.zt 3
execute if score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/front
execute if score #ok daisukes.zt matches 0 if score @s daisukes.zt_dir matches 0.. store result storage daisukes:zombie_tsunami arg.ray int 1 run scoreboard players get @s daisukes.zt_dir
execute if score #ok daisukes.zt matches 0 if score @s daisukes.zt_dir matches 0.. store result storage daisukes:zombie_tsunami arg.rd int 1 run random value 12..18
execute if score #ok daisukes.zt matches 0 if score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/ray_at with storage daisukes:zombie_tsunami arg
scoreboard players set #tries daisukes.zt 3
execute if score #ok daisukes.zt matches 0 run function daisukes:modifiers/zombie_tsunami/wave/around
execute if score #ok daisukes.zt matches 0 run function daisukes:modifiers/zombie_tsunami/wave/rays
