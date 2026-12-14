# As a player, where they are: it looks for room along the 8 corridors that start from them, in the compass
# directions (like tunnels and mines, which are dug in straight lines), starting with a random one (rays_loop), in
# case they're in a tunnel or a mine where nothing is found at random. It keeps the first direction with room (#ray)
execute store result score #ray daisukes.zt run random value 0..7
scoreboard players operation #ray daisukes.zt *= #45 daisukes.zt
scoreboard players set #rays daisukes.zt 8
function daisukes:modifiers/zombie_tsunami/wave/rays_loop
