# As a player who just pressed Shift, at their feet: plants a mine at the block center (mine/place), if they're on the
# ground, not riding (Shift dismounts) and don't have #max_mines already (those about to explode don't count)
execute if predicate daisukes:tank/riding run return 0
execute unless predicate daisukes:on_ground run return 0
scoreboard players operation #me daisukes.tk = @s daisukes.tk_id
execute store result score #n daisukes.tk if entity @e[type=minecraft:block_display,tag=daisukes.tk_mine,tag=!daisukes.tk_lit,predicate=daisukes:tank/is_me]
execute if score #n daisukes.tk >= #max_mines daisukes.tk run return run function daisukes:modifiers/tank/mine/fail
execute align xz positioned ~0.5 ~ ~0.5 run function daisukes:modifiers/tank/mine/place
