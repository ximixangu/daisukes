# As the wave's player: one zombie (member) and the next, up to #count
function daisukes:modifiers/zombie_tsunami/wave/member
scoreboard players remove #count daisukes.zt 1
execute if score #count daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/members
