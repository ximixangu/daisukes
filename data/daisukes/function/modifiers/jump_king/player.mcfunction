# As each living player, where they are. If they died or rejoined, whatever was half done is undone
execute if score @s daisukes.jk_dead matches 1.. run function daisukes:modifiers/jump_king/drop
execute if score @s daisukes.jk_left matches 1.. run function daisukes:modifiers/jump_king/drop
execute if entity @s[gamemode=spectator] run return run function daisukes:modifiers/jump_king/spectator
# Not known yet whether Jump King can work: test it. If it can't (daisukes.jk_off), they jump as usual
execute unless entity @s[tag=daisukes.jk_ok] unless entity @s[tag=daisukes.jk_off] run function daisukes:modifiers/jump_king/setup
execute unless entity @s[tag=daisukes.jk_ok] run return 0
# Space no longer jumps (if they already have it, nothing happens; respawned players get it too). Jump Boost would
# make them hop when pressing it: removed
attribute @s minecraft:jump_strength modifier add daisukes:jump_king -1 add_multiplied_total
execute if predicate daisukes:jump_king/jump_boost run effect clear @s minecraft:jump_boost

execute if score @s daisukes.jk_st matches 1.. run return run function daisukes:modifiers/jump_king/stun
execute if score @s daisukes.jk_t matches 1.. run function daisukes:modifiers/jump_king/flight
# Fall forgiveness from a jump that was going on when the modifier was deactivated
execute if entity @s[tag=daisukes.jk_fall] unless score @s daisukes.jk_t matches 1.. if predicate daisukes:jump_king/on_ground run function daisukes:modifiers/jump_king/fall_end
execute if score @s daisukes.jk_c matches 1.. run return run function daisukes:modifiers/jump_king/charge
# With jump released, they can charge again. Pressed (or held when landing), check whether they can charge
execute unless predicate daisukes:jump_king/jump run tag @s remove daisukes.jk_lock
execute unless predicate daisukes:jump_king/jump run return 0
execute unless entity @s[tag=daisukes.jk_lock] run function daisukes:modifiers/jump_king/try
