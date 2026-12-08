# Every tick, one anvil per player in the Overworld: random spot within 32 blocks, 100 blocks above them.
# "Overworld" = neither Nether nor End, so Fahare's overworld (fahare:overworld) counts too
execute as @e[type=minecraft:player,gamemode=!spectator] at @s unless dimension minecraft:the_nether unless dimension minecraft:the_end run function daisukes:modifiers/anvil_rain/spawn_anvil
