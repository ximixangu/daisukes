# Nobody jumps (jumping is a TP) and everyone climbs one-block steps by themselves. Speed isn't touched, so the field
# of view stays normal. Every tick: also for late joiners and respawns; if they have it already, nothing happens
execute as @a run attribute @s minecraft:jump_strength modifier add daisukes:ender_step -1 add_multiplied_total
execute as @a run attribute @s minecraft:step_height modifier add daisukes:ender_step 0.4 add_value

# 4-tick clock (aura)
scoreboard players add #t daisukes.ender_step 1
execute if score #t daisukes.ender_step matches 4.. run scoreboard players set #t daisukes.ender_step 0

execute as @e[type=player,gamemode=!spectator] at @s run function daisukes:modifiers/ender_step/player
