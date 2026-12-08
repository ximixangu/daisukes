# As a player mid-jump: if they moved fast along an axis (2 ticks ago or less) and stopped suddenly while still due to
# move, they hit a wall and bounce. jk_cx and jk_cz: 2 when moving fast toward +x (+z), -2 toward -x (-z).
# On the first tick in the air (#first) no speed is needed before: they jumped facing the wall
execute if score #first daisukes.jk matches 1 if predicate daisukes:jump_king/stop_x if score #ox daisukes.jk matches 500.. run scoreboard players set @s daisukes.jk_cx 1
execute if score #first daisukes.jk matches 1 if predicate daisukes:jump_king/stop_x if score #ox daisukes.jk matches ..-500 run scoreboard players set @s daisukes.jk_cx -1
execute if score #first daisukes.jk matches 1 if predicate daisukes:jump_king/stop_z if score #oz daisukes.jk matches 500.. run scoreboard players set @s daisukes.jk_cz 1
execute if score #first daisukes.jk matches 1 if predicate daisukes:jump_king/stop_z if score #oz daisukes.jk matches ..-500 run scoreboard players set @s daisukes.jk_cz -1
scoreboard players set #bx daisukes.jk 0
scoreboard players set #bz daisukes.jk 0
execute if predicate daisukes:jump_king/stop_x if score @s daisukes.jk_cx matches 1.. if score #ox daisukes.jk matches 500.. run scoreboard players set #bx daisukes.jk 1
execute if predicate daisukes:jump_king/stop_x if score @s daisukes.jk_cx matches ..-1 if score #ox daisukes.jk matches ..-500 run scoreboard players set #bx daisukes.jk 1
execute if predicate daisukes:jump_king/stop_z if score @s daisukes.jk_cz matches 1.. if score #oz daisukes.jk matches 500.. run scoreboard players set #bz daisukes.jk 1
execute if predicate daisukes:jump_king/stop_z if score @s daisukes.jk_cz matches ..-1 if score #oz daisukes.jk matches ..-500 run scoreboard players set #bz daisukes.jk 1
execute if predicate daisukes:jump_king/stop_x run scoreboard players set @s daisukes.jk_cx 0
execute if score @s daisukes.jk_cx matches 1.. run scoreboard players remove @s daisukes.jk_cx 1
execute if score @s daisukes.jk_cx matches ..-1 run scoreboard players add @s daisukes.jk_cx 1
execute if predicate daisukes:jump_king/move_px run scoreboard players set @s daisukes.jk_cx 2
execute if predicate daisukes:jump_king/move_nx run scoreboard players set @s daisukes.jk_cx -2
execute if predicate daisukes:jump_king/stop_z run scoreboard players set @s daisukes.jk_cz 0
execute if score @s daisukes.jk_cz matches 1.. run scoreboard players remove @s daisukes.jk_cz 1
execute if score @s daisukes.jk_cz matches ..-1 run scoreboard players add @s daisukes.jk_cz 1
execute if predicate daisukes:jump_king/move_pz run scoreboard players set @s daisukes.jk_cz 2
execute if predicate daisukes:jump_king/move_nz run scoreboard players set @s daisukes.jk_cz -2
# Bounce: backward on that axis, with #bounce % of the impact speed
execute if score #bx daisukes.jk matches 1 run scoreboard players operation @s daisukes.jk_vx = #ox daisukes.jk
execute if score #bx daisukes.jk matches 1 run scoreboard players operation @s daisukes.jk_vx *= #bounce daisukes.jk
execute if score #bx daisukes.jk matches 1 run scoreboard players operation @s daisukes.jk_vx /= #-100 daisukes.jk
execute if score #bz daisukes.jk matches 1 run scoreboard players operation @s daisukes.jk_vz = #oz daisukes.jk
execute if score #bz daisukes.jk matches 1 run scoreboard players operation @s daisukes.jk_vz *= #bounce daisukes.jk
execute if score #bz daisukes.jk matches 1 run scoreboard players operation @s daisukes.jk_vz /= #-100 daisukes.jk
scoreboard players operation #bx daisukes.jk += #bz daisukes.jk
execute if score #bx daisukes.jk matches 1.. run function daisukes:modifiers/jump_king/bounce
