# As a player who hit a wall: bounces. The new velocity (jk_vx, jk_vy, jk_vz) is the current one as the client reports
# it, but the push reaches them jk_lag ticks later: it pushes with the velocity they'll have then
scoreboard players operation #sx daisukes.jk = @s daisukes.jk_vx
scoreboard players operation #sy daisukes.jk = @s daisukes.jk_vy
scoreboard players operation #sz daisukes.jk = @s daisukes.jk_vz
scoreboard players operation #i daisukes.jk = @s daisukes.jk_lag
execute if score #i daisukes.jk matches 1.. run function daisukes:modifiers/jump_king/math/ahead
function daisukes:modifiers/jump_king/math/impulse
scoreboard players operation @s daisukes.jk_vx = #sx daisukes.jk
scoreboard players operation @s daisukes.jk_vy = #sy daisukes.jk
scoreboard players operation @s daisukes.jk_vz = #sz daisukes.jk
function daisukes:modifiers/jump_king/fx/bonk
