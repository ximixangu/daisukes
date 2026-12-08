# Fall damage x4 for every player (x4 on top of whatever they had), also late joiners and respawns.
# If they already have it, the command fails and does nothing
execute as @e[type=minecraft:player] run attribute @s minecraft:fall_damage_multiplier modifier add daisukes:vertigo 3 add_multiplied_total

# In the air for more than 1.5 s in a row: blindness
execute as @e[type=minecraft:player,gamemode=!spectator] run function daisukes:modifiers/vertigo/check
