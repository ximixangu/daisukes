# As a player, at the center of the block at their feet: there must be solid ground below (not air, water or grass) and
# no other mine in this block
execute if block ~ ~-0.05 ~ #daisukes:tank/loose run return run function daisukes:modifiers/tank/mine/fail
execute if entity @e[type=minecraft:block_display,tag=daisukes.tk_mine,distance=..0.5] run return run function daisukes:modifiers/tank/mine/fail
execute summon minecraft:block_display run function daisukes:modifiers/tank/mine/setup
playsound minecraft:block.iron_trapdoor.close block @a ~ ~ ~ 0.6 1.6
playsound minecraft:block.copper_bulb.turn_on block @a ~ ~ ~ 0.8 1.8
