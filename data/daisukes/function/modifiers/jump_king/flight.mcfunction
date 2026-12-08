# As a player mid-jump
scoreboard players add @s daisukes.jk_t 1
# It ends: water, ladder, gliding, flying, riding, levitation or slow falling (falls no longer count from the top here)
execute unless predicate daisukes:jump_king/free_fall run return run function daisukes:modifiers/jump_king/end
# Too long, or teleported (Ender Pearl, Ekko...): the jump no longer counts, but the fall forgiveness lasts until they
# land
execute if score @s daisukes.jk_t matches 600.. run return run function daisukes:modifiers/jump_king/lost
execute store result score #y daisukes.jk run data get entity @s Pos[1] 100
scoreboard players operation #n daisukes.jk = #y daisukes.jk
scoreboard players operation #n daisukes.jk -= @s daisukes.jk_yl
scoreboard players operation @s daisukes.jk_yl = #y daisukes.jk
execute unless score #n daisukes.jk matches -1000..1000 run return run function daisukes:modifiers/jump_king/lost
execute store result score #n daisukes.jk run data get entity @s Pos[0] 10
scoreboard players operation #m daisukes.jk = #n daisukes.jk
scoreboard players operation #n daisukes.jk -= @s daisukes.jk_xl
scoreboard players operation @s daisukes.jk_xl = #m daisukes.jk
execute unless score #n daisukes.jk matches -50..50 run return run function daisukes:modifiers/jump_king/lost
execute store result score #n daisukes.jk run data get entity @s Pos[2] 10
scoreboard players operation #m daisukes.jk = #n daisukes.jk
scoreboard players operation #n daisukes.jk -= @s daisukes.jk_zl
scoreboard players operation @s daisukes.jk_zl = #m daisukes.jk
execute unless score #n daisukes.jk matches -50..50 run return run function daisukes:modifiers/jump_king/lost
execute if predicate daisukes:jump_king/on_ground run return run function daisukes:modifiers/jump_king/ground

# First tick seen in the air (#first): the delay (jk_lag) is how long a push takes to reach the client and report back.
# If from the start they don't move where they should, they were jumping into a wall
scoreboard players set #first daisukes.jk 0
execute unless entity @s[tag=daisukes.jk_air] run function daisukes:modifiers/jump_king/airborne
execute if score #y daisukes.jk > @s daisukes.jk_ym run scoreboard players operation @s daisukes.jk_ym = #y daisukes.jk
# Going down now: forgive what they really rose (maybe a ceiling stopped them early)
scoreboard players operation #n daisukes.jk = @s daisukes.jk_ym
scoreboard players operation #n daisukes.jk -= #y daisukes.jk
execute unless entity @s[tag=daisukes.jk_top] if score #n daisukes.jk matches 6.. run function daisukes:modifiers/jump_king/top
# The predicted velocity becomes the current one; #px, #py, #pz is the previous. If they hit a wall, it may have been on
# the previous move (they got close and stopped halfway): the impact velocity is #ox, #oz, the one from then
scoreboard players operation #ox daisukes.jk = @s daisukes.jk_ox
scoreboard players operation #oz daisukes.jk = @s daisukes.jk_oz
scoreboard players operation #px daisukes.jk = @s daisukes.jk_vx
scoreboard players operation #py daisukes.jk = @s daisukes.jk_vy
scoreboard players operation #pz daisukes.jk = @s daisukes.jk_vz
scoreboard players operation @s daisukes.jk_ox = #px daisukes.jk
scoreboard players operation @s daisukes.jk_oz = #pz daisukes.jk
function daisukes:modifiers/jump_king/math/step
# Ceiling: rising fast and stopped suddenly while still due to rise
execute if predicate daisukes:jump_king/not_rising if score @s daisukes.jk_cy matches 1.. if score #py daisukes.jk matches 500.. run function daisukes:modifiers/jump_king/ceiling
execute if score @s daisukes.jk_cy matches 1.. run scoreboard players remove @s daisukes.jk_cy 1
execute if predicate daisukes:jump_king/rising run scoreboard players set @s daisukes.jk_cy 2
# Walls
execute if score #bounce daisukes.jk matches 1.. run function daisukes:modifiers/jump_king/walls
