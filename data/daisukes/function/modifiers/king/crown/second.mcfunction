# As a crown, every second.
# Nobody within 64 blocks (same world): it fades, and its King, if any, abdicates
execute unless entity @e[type=minecraft:player,gamemode=!spectator,distance=..64] run return run function daisukes:modifiers/king/crown/fade

# No King: when the interregnum ends it looks for an heir around. If it finds none in 30 s, it fades
execute if entity @s[tag=!daisukes.king_reign,tag=!daisukes.king_fly] if score @s daisukes.king matches ..-600 run return run function daisukes:modifiers/king/crown/fade
execute if entity @s[tag=!daisukes.king_reign,tag=!daisukes.king_fly] if score @s daisukes.king matches ..0 run function daisukes:modifiers/king/crown/seek

# Bobs up and down (1 s each way)
execute if entity @s[tag=!daisukes.king_fly] if score #bob daisukes.king matches 0 run data merge entity @s {start_interpolation: 0, interpolation_duration: 20, transformation: {translation: [0f, 0.4f, 0f]}}
execute if entity @s[tag=!daisukes.king_fly] if score #bob daisukes.king matches 1 run data merge entity @s {start_interpolation: 0, interpolation_duration: 20, transformation: {translation: [0f, 0.15f, 0f]}}
