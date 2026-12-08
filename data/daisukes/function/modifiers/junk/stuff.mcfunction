# As a player, at their feet. Junk into an empty inventory slot (0-8 hotbar, 9-35 the rest): first 6 random tries (so it
# spreads everywhere) and, if they're full, all the others in order.
# With a full inventory none fits, but the ground junk keeps coming
scoreboard players set @s daisukes.junk 0
scoreboard players set #junk_try daisukes.math 0
execute store result storage daisukes:temp junk.slot int 1 run random value 0..35
execute if function daisukes:modifiers/junk/try_slot run playsound minecraft:item.bundle.insert player @s ~ ~ ~ 0.7 1.2
