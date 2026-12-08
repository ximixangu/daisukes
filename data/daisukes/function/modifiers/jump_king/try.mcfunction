# As a player holding jump who isn't charging: starts if possible (on the ground, not riding, out of water, ladders and
# scaffolding, where space rises as usual). Not mid-jump or splatted
execute if score @s daisukes.jk_t matches 1.. run return 0
execute if score @s daisukes.jk_st matches 1.. run return 0
execute unless predicate daisukes:jump_king/can_charge run return 0
# Not if something else froze them (Clockwork, Gorgun's Gaze...) or took their jump (Grasping Roots...)
execute store result score #spd daisukes.jk run attribute @s minecraft:movement_speed get 100000
execute if score #spd daisukes.jk matches ..0 run return 0
function daisukes:modifiers/jump_king/jump_ok
execute if score #j daisukes.jk matches ..0 run return 0

scoreboard players set @s daisukes.jk_c 1
# Feet locked to the ground while charging
attribute @s minecraft:movement_speed modifier remove daisukes:jump_king
attribute @s minecraft:movement_speed modifier add daisukes:jump_king -1 add_multiplied_total
function daisukes:modifiers/jump_king/fx/charge
