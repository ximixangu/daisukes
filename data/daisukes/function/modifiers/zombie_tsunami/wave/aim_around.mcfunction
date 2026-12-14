# As a player, where they are, with no direction with room for a front (aim): is there room on any side, 10-18
# blocks away? (wave/around in probe mode, 3 tries). If not, this wave won't come (-2)
scoreboard players set #ok daisukes.zt 0
scoreboard players set #tries daisukes.zt 3
function daisukes:modifiers/zombie_tsunami/wave/around
execute if score #ok daisukes.zt matches 0 run scoreboard players set @s daisukes.zt_dir -2
