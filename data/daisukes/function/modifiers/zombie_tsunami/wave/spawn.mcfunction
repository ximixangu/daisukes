# As the wave's player (tag daisukes.zt_me), where they are: #count come out, one by one (members). Zombified
# piglins come angry for 1 minute (#anger_end, in game time). At the front, now and then, a rider (crest; Overworld
# only, with a front and from wave #crest_from on). And the wave arrives bursting a door open
execute store result score #anger_end daisukes.zt run time query gametime
scoreboard players add #anger_end daisukes.zt 1200
execute store result storage daisukes:zombie_tsunami arg.yaw int 1 run scoreboard players get @s daisukes.zt_dir
function daisukes:modifiers/zombie_tsunami/wave/members
execute if score #spawned daisukes.zt matches 1.. if score @s daisukes.zt_dir matches 0.. if score @s daisukes.zt_n >= #crest_n daisukes.zt unless dimension minecraft:the_nether unless dimension minecraft:the_end run function daisukes:modifiers/zombie_tsunami/wave/crest
execute if score #spawned daisukes.zt matches 1.. if score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/crash with storage daisukes:zombie_tsunami arg
execute if score #spawned daisukes.zt matches 1.. unless score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/crash_all
